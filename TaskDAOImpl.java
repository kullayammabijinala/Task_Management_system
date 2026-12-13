package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Task;
import com.utility.DBconnection;

public class TaskDAOImpl implements TaskDAO {
    boolean status=false;

	@Override
	public boolean createTask(Task task) {
		String sql = "insert into tasks(task_name,task_description,story_points,assigned_to) values(?,?,?,?)";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setString(1,task.getTask_name() );
			st.setString(2,task.getTask_description() );
			st.setInt(3,task.getStory_points());
			st.setString(4, task.getAssigned_to());
			int n=st.executeUpdate();
			if(n>0) {
				status=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public List<Task> findAlltasks() {
		List<Task> listofTasks=new ArrayList<Task>();
		
		String sql = "select * from tasks";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			
			ResultSet rs = st.executeQuery();// 10
			while(rs.next()) {
				Task task=new Task();//default 0 null
				
				task.setTask_id(rs.getInt("task_id"));
				task.setTask_name(rs.getString("task_name"));
				task.setTask_description(rs.getString("task_description"));
				task.setStory_points(rs.getInt("story_points"));
				task.setAssigned_to(rs.getString("assigned_to"));
				listofTasks.add(task);
			}
			System.out.println("list of task :"+listofTasks);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return listofTasks;
	}

	@Override
	public Task findTaskById(int taskid) {
		Task task=new Task();
		
		String sql = "select * from tasks where task_id=?";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setInt(1, taskid);
			ResultSet rs = st.executeQuery();
			if(rs.next()) {
				task.setTask_id(rs.getInt("task_id"));
				task.setTask_name(rs.getString("task_name"));
				task.setTask_description(rs.getString("task_description"));
				task.setStory_points(rs.getInt("story_points"));
				task.setAssigned_to(rs.getString("assigned_to"));
				System.out.println("task :"+task);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return task;
	}

	@Override
	public boolean deleteTaskById(int taskId) {
		String sql = "delete from tasks where task_id=?";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setInt(1, taskId);
			
			int n=st.executeUpdate();//1
			if(n>0) {
				status=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public boolean updateTask(Task uptask) {
		String sql = "update tasks set task_name=?,task_description=?,story_points=?,assigned_to=? where task_id=?";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setString(1,uptask.getTask_name() );
			st.setString(2,uptask.getTask_description() );
			st.setInt(3,uptask.getStory_points());
			st.setString(4, uptask.getAssigned_to());
			st.setInt(5, uptask.getTask_id());
			
			int n=st.executeUpdate();//1
			if(n>0) {
				status=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

}
