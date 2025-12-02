package com.vcube.model;

public class Alumni {
    private int id;
    // Added 'resume' field
    private String name, email, password, role, branch, passoutYear, company, designation, location, profilePic, bio, resume;

    // Getters and Setters
    public int getId() { return id; } 
    public void setId(int id) { this.id = id; }

    public String getName() { return name; } 
    public void setName(String name) { this.name = name; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; } 
    public void setRole(String role) { this.role = role; }

    public String getBranch() { return branch; } 
    public void setBranch(String branch) { this.branch = branch; }

    public String getCompany() { return company; } 
    public void setCompany(String company) { this.company = company; }

    public String getDesignation() { return designation; }
    public void setDesignation(String designation) { this.designation = designation; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getPassoutYear() { return passoutYear; } 
    public void setPassoutYear(String passoutYear) { this.passoutYear = passoutYear; }

    public String getProfilePic() { return profilePic; } 
    public void setProfilePic(String profilePic) { this.profilePic = profilePic; }

    public String getBio() { return bio; } 
    public void setBio(String bio) { this.bio = bio; }

    // --- NEW RESUME METHODS ---
    public String getResume() { return resume; }
    public void setResume(String resume) { this.resume = resume; }
}