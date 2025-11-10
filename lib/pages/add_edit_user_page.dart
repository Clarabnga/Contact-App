import 'package:flutter/material.dart';
import 'package:test_project/models/user_model.dart';
import '/widgets/custom_text_form_field.dart';

class AddEditUserPage extends StatefulWidget {
  final User? user;
  const AddEditUserPage({super.key, this.user});

  @override
  State<AddEditUserPage> createState() => _AddEditUserPageState();
}

class _AddEditUserPageState extends State<AddEditUserPage> {
  final _formKey = GlobalKey<FormState>(); //gobalkey -> manage our form

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _usernameController;
  late final TextEditingController _phoneController;
  
  String _selectedRole = 'Friend';
  DateTime? _selectedBirthday;

  @override
  void initState(){
    super.initState();

  _nameController = TextEditingController(text: widget.user?.name?? '');
  _usernameController = TextEditingController(text: widget.user?.username?? '');
  _emailController = TextEditingController(text: widget.user?.email?? '');
  _phoneController = TextEditingController(text: widget.user?.phone?? '');

  if(widget.user != null){
    _selectedRole = widget.user!.role;
    _selectedBirthday = widget.user!.birthday;
  }
  }

  @override
  void dispose(){
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveForm(){

    //trigger validation on fall textformfiled in the form
    if(_formKey.currentState!.validate()){
      final now = DateTime.now();
      if(widget.user == null){
      final newUser = User(
        id: widget.user?.id ?? DateTime.now().millisecondsSinceEpoch,
        name: _nameController.text,
        email: _emailController.text,
        username: _usernameController.text,
        phone: _phoneController.text,
        role: _selectedRole,
        createdAt: now,
        updatedAt: now,
        birthday: _selectedBirthday,
        avatarUrl: 'https://robohash.org/${_usernameController.text}.png',
      );
      Navigator.pop(context, newUser);
      }else{
        final updatedUser = widget.user!.copyWith(
          name: _nameController.text,
          username: _usernameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          role: _selectedRole,
          updatedAt: now,
          birthday: _selectedBirthday,
        );
        Navigator.pop(context, updatedUser);
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async{
    final DateTime? picked = await showDatePicker(
      context: context, 
      initialDate: _selectedBirthday ?? DateTime.now(), 
      firstDate: DateTime(1900), 
      lastDate: DateTime.now()
      );
      if(picked != null && picked  != _selectedBirthday){
        setState(() {
          _selectedBirthday = picked;
        });
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user == null ? 'Add new contact' : 'Edit contact'),
        actions: [
          IconButton(
            onPressed: _saveForm,
            icon: const Icon(Icons.save)
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameController,
                labelText: 'Fullname',
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'please enter ur name';
                  }
                  return null;
                },
              ),
              CustomTextFormField(
                controller: _emailController,
                labelText: 'Email',
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'please enter ur email';
                  }
                  if(!value.contains('@')){
                    return 'invalid email';
                  }
                  return null;
                },
              ),
              CustomTextFormField(
                controller: _usernameController,
                labelText: 'Username',
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'please enter ur username';
                  }
                  return null;
                },
              ),
              CustomTextFormField(
                controller: _phoneController,
                labelText: 'Phone Number',
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'please enter ur phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20,),
              const Text('Birthday', style: TextStyle(fontSize: 14),),
              const SizedBox(height: 8),
              ListTile( 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  side: BorderSide(color: Colors.grey.shade700)
                   ),
                leading: const Icon(Icons.calendar_today),
                title: Text(
                  _selectedBirthday == null ? 'Select a date' : '${_selectedBirthday!.day}/${_selectedBirthday!.month}/${_selectedBirthday!.year}'),
                  onTap: () => _selectDate(context),
              ),
              const SizedBox(height: 20),
              const Text('Role', style: TextStyle(fontSize: 16),),
              RadioListTile<String>(
                title: const Text('Friend'),
                value: 'Friend', 
                groupValue: _selectedRole,
                onChanged: (value){
                  setState(() {
                    _selectedRole = value!;
                  });
                }
                ),
                RadioListTile<String>(
                  title: const Text('Family'),
                  value: 'Family', 
                  groupValue: _selectedRole, 
                  onChanged: (value){
                    setState(() {
                      _selectedRole = value!;
                    });
                  }
                  ),
                  RadioListTile<String>(
                    title: const Text('Work'),
                    value: 'Work', 
                    groupValue: _selectedRole, 
                    onChanged: (value){
                      setState(() {
                        _selectedRole = value!;
                      });
                    }
                  )
            ],
          ),
        ),
        ),
    );
  }
}
