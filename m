Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385549;
	b=oPcze5eKsvVV40PlRescnyrc1UXAWRPBCJl36oZ8KhZTgo4ibrtyE9riBEZXcRp6s6te
	 AvI3PHVgbMsSPycKJfE6YlH3jJuJa+kBefQFCbK/ab3OpG0XZkyuBiNt8dyN6uKXiwCWp
	 KIt1NgI1P6AN0dKP5bgPXBEWAAlfsjFwyQ4d7AeLEMyZXKxXCljWUalJwuZnBn1byz3Dr
	 5KhQU0KnBfH7T3PSGmuiIGx2fY+BdUVLh6ruesLeLyfYxUCOMBmt1ifPjiH3Krvgx/pBZ
	 lT0Sn5nejGXblr5qWlbZcBB2wPVO9Awd0VnydqUb7DvLcNLfFJoQKJ9Z4RYq6/v5ZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385549;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8o8kMStKf1ZAK39nvzZwrkIF7yX2Aw3OIdZf0FPkXRQ=;
	b=d/jOBA8gU5deXVNXXF9MFCG5yjR4ZgVpEbZ270si8kMvlTRFwXktvoCI0K6gNXOZhxom
	 fZ4GKvVsiEc6uYv09SPrZo7nzKwXqT8sqlZqhsrXS2rHP1w6bXfS7pyJZvwZGMUlrU1i2
	 K5Ia6d8Q3bPk0SNa1duDV2JoFKIE/lKg9T/Ycnzan+95maHxLR0CIe1xnOVXAcThTU+vL
	 C4TMKrpBrg9p50h0khwuzrtHtm/zyowVZfq7NMmRW3N0QDCe1mG5VLO3Fca0PEsTPaI+Z
	 I/0HIWZRKjPFDaPjTJOU+inoVlyG0g+b7Mp7y6P+Rj7q2qbavUR3oA8oqP+4uE1z9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tH1Ur1zk;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=k6Sl4upM;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AAA606A32D;
	Wed, 16 Dec 2026 01:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AAA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tH1Ur1zk;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=k6Sl4upM
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1eu9E4172320;
	Tue, 15 Dec 2026 20:45:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=8o8kMStKf1ZAK39n
	vzZwrkIF7yX2Aw3OIdZf0FPkXRQ=; b=tH1Ur1zke6jkm5X+DMw8kKxYNGc/llMK
	iAi46QCb68pThsx5RWULhSSFp8+fn3TsPH4qIbbl5V96jXaxfFrTjRq7BcMAnXJV
	Gatch9X0fzRu4pKjXI6KjvFRXAND74u3BlhrLXzlNuPlwV4CXYQ5bqAg97JW89eR
	lFKVO5j29IOdIZX76xEoG5lbUQqrme8m6db9LN5VMIr8Y0jPIxLN/932EzVZ3Ifc
	K04qeslF5ffGrgPrkY4G8C4khpf5yRyDjrAW9/ACAP6cnNzPUFxHu+/3H+3OHI5s
	8yFQ47hT2tTXm+lXcSYQ7HKJu/Y5kOxLWZYfjERlTMwedCvJ+M05OA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=8o8kMStKf1ZAK39nvzZwrkIF7yX
	2Aw3OIdZf0FPkXRQ=; b=k6Sl4upMxDivAz/Ol7I8PesboqhZZgwCtNSZ7CWqL8i
	DdX+C0oNHskI3A6yXEeDKcp8bEcJpd/mb7b6WvX2Vm7C1g3zkQzen9cq0m1cvnYL
	8SfaKoWw4xDQWXzLitrWLa1bZlnmYeSObe31EQqn63BaFIRl3P1PFiWDUF5ZESrw
	Kf8zhhRu+6JT7ZZFA4VxkGNY9ImQUrRtfaUiFk3bGxpQM1dZnu0NQ0wkdYtdqD5e
	v87JUVpP4bfhrXW0q8E7iCPtsH09HMtiuRaDTF4yChGMNbgi482peVeWGis3BdJK
	rNRXFMTpbka8OwjUy4CY4FuqbW8OJMjg2C63fy8VSDg==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5snsa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 20:45:44 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BG1jhWa000770
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 20:45:43 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 20:45:43 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 20:45:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 15 Dec 2026 20:45:42 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BG1jVhO016649;
	Tue, 15 Dec 2026 20:45:34 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH 0/2] iio: adc: ad4000: Add support for ADAQ7980 and ADAQ7988
Date: Tue, 15 Dec 2026 22:45:22 -0300
Message-ID: <cover.1797213543.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b21ed48 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=KqSoC7frpFyJb8hJ0esA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: fio9rIEcxLpVZQX-9gvLE7iUPrvbSM3s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX1X/Mwrj8Kmi0
 yzmdZoZP2kQoqiyGvf9OORr9kbopCsru7QYFbfUriPCiS4Q5Ycsz0TfjoB8cpg8BgMIOMBb2QJ8
 J2EBi8MT7Alax+NsQai1UT8pnRs08itQoSj1EmkiiIJ8JrEorOe16ONZ8kYRem+6WGW4oojeUlX
 SLcu1jmSk6ZIi8vpdWNvJ3ggqbMk/oEeb8baTgUeXTJymXDc8rp+vl+nNqhghMWwRSzoNaJXlc/
 uoHgQ51ferQjjp1ayPcO453JTBoytqVRIiUPs+F+I7J3qxlpHeK371IjRvzYZx1/LXmAD2r7O0d
 cqKa1LH6mJID7I2kbICW/FDeUWsGYAWsEktC0/iSQxb+76sRLeBT9R1bIdhPUkCnF3ssxrnjh5E
 Wobkb+fxO0MVjIkg7ENVZgIwvlz6nDo/1jL9cNTLzTtRNlgqb0BX7sWQBwvhWaQSG/WnIGj44Wj
 BWFW+8tf3h+MWbiBSeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX5b/Ij0R8D0ZI
 pKuzW+KcM6Cc6BXcgXxRP14fJjIjyDLG5uhqiXytRiGdUD2lPqtPtukgWs4VVbmX0nHXBrlR39R
 0S0qVIsUpT64DKuEN9Qof44pPooVCenwEDI92AYt/lJmVFffzjCP
X-Proofpoint-GUID: fio9rIEcxLpVZQX-9gvLE7iUPrvbSM3s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1011
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006

From: Jonathan Santos <Jonathan.Santos@analog.com>

This series extends the ad4000 driver to add support for the ADAQ7980 and
ADAQ7988.

The ADAQ7980 (1 MSPS) and ADAQ7988 (500 kSPS) are 16-bit µModule data
acquisition systems. Each one uses a PulSAR ADC, the same core as
the AD7980/AD7988, together with a reference buffer and an LDO
regulator. Their digital interface is the same as the AD7983's. They are
single-channel and pseudo-differential, have no configuration register,
and need no input data from the host. Because of that, the driver needs
no new code paths, only new chip info and timing entries.

Patch 1 adds the compatibles to the existing ad4000 binding, with
adi,ad7983 as the fallback. Patch 2 adds the chip info and conversion time
specs for both parts, along with the SPI and OF match table entries.

Jonathan Santos (2):
  dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
  iio: adc: ad4000: Add support for ADAQ7980/88

 .../bindings/iio/adc/adi,ad4000.yaml          |  3 ++
 drivers/iio/adc/ad4000.c                      | 32 +++++++++++++++++++
 2 files changed, 35 insertions(+)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.34.1

