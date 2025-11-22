using System.Collections.Generic;

public static class UserStore
{
    public static List<User> Users = new List<User>();
}

public class User
{
    public string Username { get; set; }
    public string Password { get; set; }
}
