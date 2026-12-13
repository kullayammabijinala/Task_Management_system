package com.dao;

import java.util.List;

import com.model.Task;

public interface TaskDAO {
      boolean createTask(Task task);
      List<Task> findAlltasks();
      Task findTaskById(int taskid);
      boolean deleteTaskById(int taskId);
      boolean updateTask(Task uptask);
}
