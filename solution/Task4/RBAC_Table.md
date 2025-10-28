| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| `security-privileged` (ClusterRole) | get/list/watch secrets, configmaps; get/list/watch pods, deployments, events, nodes; view logs; запрещено create/update/delete | Группа ИБ |
| `cluster-readonly` (ClusterRole) | get/list/watch на все namespaced ресурсы (pods, services, deployments, ingresses, configmaps, secrets*только список без данных) | BI‑аналитики, менеджеры |
| `ns-operator` (Role в namespace) | create/update/patch/delete deployments, services, configmaps, secrets; rollout; без прав cluster‑scope | DevOps функциональных команд |
| `finance-readonly` (Role в `finance`) | get/list/watch resources в ns `finance`; без доступа к другим ns | Бухгалтерия |
| `data-dwh-readonly` (Role в `data`) | get/list/watch configmaps, pods, jobs в ns `data` | Команда Data |
