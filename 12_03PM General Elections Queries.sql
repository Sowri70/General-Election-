SELECT * FROM constituencywise_details;
SELECT * FROM constituencywise_results;
SELECT * FROM partywise_results;
SELECT * FROM states;
SELECT * FROM statewise_results;
select DISTINCT COUNT(Party) as Parties, 
       Party
       from partywise_results
       GROUP BY Party 
       ORDER BY Parties desc;

-- Total Number of Seats 
SELECT DISTINCT COUNT(Parliament_Constituency) AS Total_Seats 
       from constituencywise_results;

-- What are the total number of seats available for elections in each state?

SELECT s.State,
       COUNT(cr.Parliament_Constituency) AS Number_of_Seats
       FROM constituencywise_results AS cr
       JOIN statewise_results AS 
            sr ON sr.Parliament_Constituency = cr.Parliament_Constituency
       JOIN states AS s ON s.State_ID = sr.State_ID
       GROUP BY s.State
       ORDER BY Number_of_Seats desc;

-- Total Seats won by NDA Alliance
SELECT 
    SUM(CASE 
            WHEN party IN (
                'Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
            ) THEN [Won]
            ELSE 0 
        END) AS NDA_Total_Seats_Won
FROM 
    partywise_results;


-- Seats Won by NDA Alliance Parties

SELECT 
    party as Party_Name,
    won as Seats_Won
FROM 
    partywise_results
WHERE 
    party IN (
        'Bharatiya Janata Party - BJP', 
        'Telugu Desam - TDP', 
		'Janata Dal  (United) - JD(U)',
        'Shiv Sena - SHS', 
        'AJSU Party - AJSUP', 
        'Apna Dal (Soneylal) - ADAL', 
        'Asom Gana Parishad - AGP',
        'Hindustani Awam Morcha (Secular) - HAMS', 
        'Janasena Party - JnP', 
		'Janata Dal  (Secular) - JD(S)',
        'Lok Janshakti Party(Ram Vilas) - LJPRV', 
        'Nationalist Congress Party - NCP',
        'Rashtriya Lok Dal - RLD', 
        'Sikkim Krantikari Morcha - SKM'
    )
ORDER BY Seats_Won DESC;

-- Total Seats won by I N D I A Alliwance 

SELECT 
    SUM(CASE 
            WHEN party IN (
                'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
            ) THEN [Won]
            ELSE 0 
        END) AS INDIA_Total_Seats_Won
FROM 
    partywise_results;


-- Seats won I N D I A Alliance parties


SELECT 
    party as Party_Name,
    won as Seats_Won
FROM 
    partywise_results
WHERE 
    party IN (
        'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
    )
ORDER BY Seats_Won DESC;




-- Add new column field in table party_wise results to get the Party Alliance 

ALTER TABLE partywise_results
ADD party_alliance VARCHAR(50)

UPDATE partywise_results
SET party_alliance = 'I N D I A'
WHERE party IN ('Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India  (Marxist) - CPI(M)',
     'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',	
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
);


UPDATE partywise_results
SET party_alliance = 'NDA'
WHERE party IN (
    'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal  (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal  (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
);

UPDATE partywise_results
SET party_alliance = 'OTHER'
WHERE party_alliance IS NULL;


-- Which party alliance (NDA, I.N.D.I.A, or OTHER) won the most seats across all states?

SELECT 
    p.party_alliance,
    COUNT(cr.Constituency_ID) AS Seats_Won
FROM 
    constituencywise_results cr
JOIN 
    partywise_results p ON cr.Party_ID = p.Party_ID
WHERE 
    p.party_alliance IN ('NDA', 'I N D I A', 'OTHER')
GROUP BY 
    p.party_alliance
ORDER BY 
    Seats_Won DESC;


-- Part II


-- Winning candidate's name, their party name, total votes and the magin of victory
-- for a specific state and the constituency

SELECT cr.Winning_Candidate, 
          p.Party, 
          p.party_alliance, 
          cr.Total_Votes, 
          cr.Margin, 
          cr.Constituency_Name, 
          s.State
    FROM constituencywise_results cr
    JOIN partywise_results p ON cr.Party_ID = p.Party_ID
    JOIN statewise_results sr ON cr.Parliament_Constituency = sr.Parliament_Constituency
    JOIN states s ON sr.State_ID = s.State_ID
    WHERE s.State = 'Uttar Pradesh' AND cr.Constituency_Name = 'AMETHI';
              

-- What is the distribution of EVM votes versus postal votes for candidates in a specific
-- constituency

SELECT cd.Candidate, 
       cd.Party,
       cd.EVM_Votes, 
       cd.Postal_Votes,
       cd.Total_Votes,
       cr.Constituency_Name
       FROM constituencywise_details as cd 
       JOIN constituencywise_results as cr ON cr.Constituency_ID = cd.Constituency_ID
       WHERE cr.Constituency_Name = 'MATHURA'
       ORDER BY cd.Total_Votes; 

      
       

-- Which parties won the most seats in a State, and how many seats did each party win?

SELECT 
        p.party, 
        COUNT(cr.constituency_id) as Seats_Won
        FROM constituencywise_results as cr 
        JOIN partywise_results as p ON p.Party_ID = cr.Party_ID
        JOIN statewise_results AS sr ON sr.Parliament_Constituency = cr.Parliament_Constituency
        JOIN states AS s ON s.State_ID = sr.State_ID
        WHERE s.State = 'Uttar Pradesh'
        GROUP BY p.Party
        ORDER BY Seats_Won DESC;





-- What is the total number of seats won by each party alliance (NDA, I N D I A, 
-- and Other) in each state for the India Elections 2024


SELECT 
      s.State as State_Name, 
      SUM(CASE WHEN pr.party_alliance = 'NDA' then 1 ELSE 0 END) AS NDA_Seats_Won, 
      SUM(CASE WHEN pr.party_alliance = 'I N D I A' then 1 ELSE 0 END) AS INDIA_Seats_Won, 
      SUM(CASE WHEN pr.party_alliance = 'OTHER' then 1 ELSE 0 END) AS Other_Seats_Won
      FROM constituencywise_results AS cr
      JOIN partywise_results as pr ON pr.Party_ID = cr.Party_ID
      JOIN statewise_results as sr ON sr.Parliament_Constituency = cr.Parliament_Constituency 
      JOIN States as S ON sr.State_ID = S.State_ID
      WHERE pr.party_alliance IN ('NDA', 'I N D I A', 'OTHER')
      GROUP BY s.State 
      ORDER BY s.State;

-- Which candidate received the highest number of EVM votes in each constituency
-- (Top 10)

SELECT TOP 10
      cr.Constituency_ID, 
      cr.Constituency_Name, 
      cd.Candidate, 
      cd.EVM_Votes 
      FROM constituencywise_details AS cd
      JOIN constituencywise_results AS cr ON cr.Constituency_ID = cd.Constituency_ID
      WHERE 
          cd.EVM_Votes = (
          SELECT MAX(cd1.EVM_Votes)
          FROM constituencywise_details AS cd1
          WHERE cd1.Constituency_ID = cd.Constituency_ID

          )
          order by EVM_Votes DESC;




-- Which candidate won and which candidate was the runner-up in each constituency
-- of state for the 2024 Elections 

With RankedCandidates AS (
     SELECT 
     cd.Constituency_ID, 
     cd.Candidate, 
     cd.Party, 
     cd.EVM_Votes,
     cd.Postal_Votes, 
     cd.EVM_Votes + cd.Postal_Votes as Total_Votes,
     ROW_NUMBER() OVER (PARTITION BY cd.Constituency_ID ORDER BY cd.EVM_Votes +
     Postal_Votes DESC) AS VoteBank 
     FROM constituencywise_details AS cd 
     JOIN constituencywise_results AS cr ON cd.Constituency_ID = cr.Constituency_ID
     JOIN statewise_results AS sr ON cr.Parliament_Constituency = sr.Parliament_Constituency
     JOIN states as s ON s.State_ID = sr.State_ID
     WHERE s.State = 'Tamil Nadu'
     )
     SELECT 
        cr.Constituency_Name, 
        MAX(CASE WHEN rc.VoteBank = 1 THEN rc.candidate END) AS winning_candidate, 
        MAX(CASE WHEN rc.VoteBank = 2 THEN rc.candidate END) AS runnersup_Candidate
        FROM RankedCandidates AS rc
        JOIN constituencywise_results AS cr ON cr.Constituency_ID = rc.Constituency_ID
        GROUP BY cr.Constituency_Name
        ORDER BY cr.Constituency_Name;

-- For the state of Tamil Nadu, what are the total number of seats, total number of candidates
-- total number of parties, total voters (including EVM and postal) and the breakdown of EVM and postal
-- votes?

SELECT 
      COUNT(DISTINCT cr.Constituency_ID) AS total_no_of_seats,
      COUNT(DISTINCT cd.Candidate) AS total_no_of_candidates,
      COUNT(DISTINCT p.Party) AS no_of_parties,
      SUM(cd.EVM_Votes) AS total_EVM_Votes,
      SUM(cd.Postal_Votes) as total_Postal_Votes, 
      SUM(cd.EVM_Votes + cd.Postal_Votes) as Total_Votes 
      FROM constituencywise_results AS cr
      JOIN constituencywise_details AS cd ON cd.Constituency_ID = cr.Constituency_ID 
      JOIN statewise_results AS sr ON sr.Parliament_Constituency = cr.Parliament_Constituency 
      JOIN states AS S ON s.State_ID = sr.State_ID 
      JOIN partywise_results AS p ON p.party_ID = cr.party_ID
      WHERE s.state = 'Tamil Nadu';

