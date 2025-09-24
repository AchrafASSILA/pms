<?php

use Illuminate\Database\Eloquent\Model;

class Patient extends Model
{
    protected $table = 'patients';
    protected $fillable = ['first_name','last_name','dob','gender','photo'];
    public $timestamps = false;
}
