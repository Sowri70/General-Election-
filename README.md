A deep dive into Indian General Election results data. Queries were written to explore constituencies, parties, and alliances.

Highlights:

✅ Parties Overview – Count distinct political parties contesting.

✅ Seats by State – Find how many parliamentary constituencies exist in each state.

✅ Total Seats – Calculate overall seats available in the election.

✅ Alliance Performance – Measure NDA’s seat count across constituencies.

✅ State-level Trends – Compare state-by-state results with joins across multiple tables (constituencywise_results, statewise_results, states).

Sample Query – Seats by State:

SELECT s.State,
       COUNT(cr.Parliament_Constituency) AS Number_of_Seats
FROM constituencywise_results AS cr
JOIN statewise_results AS sr 
     ON sr.Parliament_Constituency = cr.Parliament_Constituency
JOIN states AS s 
     ON s.State_ID = sr.State_ID
GROUP BY s.State
ORDER BY Number_of_Seats DESC;


🔎 This query identifies how many constituencies (seats) each state has for elections.


📌 About Me

I’m Rajan Sowri, an aspiring Business Analyst / Data Analyst with hands-on SQL experience.
This portfolio highlights my ability to turn raw data into meaningful insights through efficient querying.

🔗 Connect with me:

LinkedIn

GitHub

📜 License

This repository is licensed under the MIT License – feel free to use the queries and adapt them for your own learning.
