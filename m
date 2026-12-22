Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925946;
	b=WcZiIHAqfk8LrKoZOCXZ1afbEqj57sWmWtFZ1c+tCHvKingBxyedmTtvFMXvnGaT+CZS
	 NYZfC/AZD/eHBfmCwsdQP2LkwmnX5LQkrqKtGN+ecD2SiLDfcB8Y4OaAHDjQRautvVeDU
	 uvpHkJjnX7k5GLW7cfEJgY+VEwjHPjZQEIzYvkZqz5v+O4lZt51BuFYfEC+PyyfFjVrLo
	 oG56mLRtxaNIzuTB934PfJuBNLxKmshJihWaQwL+DufyeXYOQ64tHUczJLk3DMjsKLn0n
	 qE7q2Ah3AiHeKLsWtoLrjkzTD0nkxaAEAERRVm2fb+dqW+0UBJ55vpzbGxvhNb//RTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925946;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TciMjr5NsgdTOF7n98/BhlDQVIVTFLvjohGBysldic8=;
	b=IQ7+uF0mBrd0KCQjIH+D6WoetAMeXSM4RqSyVphNMfWoGRqhxgBL8MSrXwDBldIaJ6XH
	 vFdF/yuAJQLhpwFaRbUPY5fFAa1dvOp5Iw7C0vfi88obs4tbmVrt8hx8zCd5trTEwBcN2
	 fTfaXnS1UnmVcldUfWT5waSE+ilLqFI8J2VGBzsnCHeRVH6i75ofLl+ivWMeHKJ3uNiAV
	 CrYhJBxUY8f87mDHit+ijh7eKgjvn5n5oahA/QrdeokEpOcdxZqP0KBn1bfY6K9IW+QYO
	 jCoa9UHskX9KS7W04J1wMwv5VnIAgA7Hd/nzezBif5nV1fyxS2HilZWTTZ/zMzNbYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="RxhMy/eM";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NdsgPFPq;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81042606A31A;
	Tue, 22 Dec 2026 07:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81042606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RxhMy/eM;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NdsgPFPq
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5ULLE3158678;
	Tue, 22 Dec 2026 02:52:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=TciMjr5NsgdTOF7n
	98/BhlDQVIVTFLvjohGBysldic8=; b=RxhMy/eM+af0UV24VeZgCUq1I1p+ctul
	O1g+pl5pccfm2OXO/ErRDmY3CRmfrsaidJf078aN6pnFOaqOJ0S+FlCpacbd1aZF
	APHbMFFLuMVD4uLM8quEqLaNLA36vzKiHnxKsunHv+QzlRVD0dy5lHfTaeONlvgv
	otGWvgweAKUUKguVfiowU+kfotKlZ3wb6EsrJudTzN5UXxYTgvKvfo4fVmfBh3a3
	GjG/5+nio6byPMCOUKo78eEEXNpC1VJtzsL3dLS0Z55lAXXWgETfYDEEBP41mQsL
	99+OZpQ2sH1uabe4uxOlYFM56KC0FHUKq9PTdgyda7XXts2LP3GxVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=TciMjr5NsgdTOF7n98/BhlDQVIV
	TFLvjohGBysldic8=; b=NdsgPFPqMw/yKuIVnE2GHebJ0bJeB6OmWZmAkn7VxbK
	owBp14LFgrP185opk7iHZI+5XCPysxu4+VkFmUpej8mBkv1MRMTLVROeInme+9iq
	vgCfpsPn1ccQ4JR2SMppuZ2tZuyLCV6BXeC7v/JGLec3Jby6EP9eqxL3pzl2ZkxX
	bl6EIs2lAx5CQt7hf/Ari1qnVfSQ4hJOMWXBNJ6NrEwWOpd1MAdKY1WcnNE1ozmJ
	qTAvdFT8LOVF2FLaldo8omFc+mHc6NMKr/ispZITjHv02n3NFxS/0/ZhgkFwwZha
	q1HrIN4XTRAetCU/mh3jtAZ3lICy50t+3DdHWTyFqlQ==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mdw88-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 02:52:22 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BM7qJEX019621
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 02:52:19 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 02:52:18 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 02:52:18 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BM7q7ut031788;
	Tue, 22 Dec 2026 02:52:10 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH v2] iio: adc: max40080: disable the unused alert sources
Date: Tue, 22 Dec 2026 09:51:59 +0200
Message-ID: <20261222075159.294244-1-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzVGZKeBMwlQq
 NO5rxGgou773hDgnwRKKdM9yt2zWVqDLLN9YbAQLxEzfl1JNn6kXnNxqFVmiUj7+E9Gj6hpZM3h
 7DBym3O68+mDNzrQ810k//Xvdlq6jM28vyK0t6EqCn9raRNyZHCZVXeXw1ug7DNNGGFIeCfSuZz
 tEO6e8MbmhwJfWcigD33YglpEuF2Bs+K6i31ttzU4KQiHpCBJx6wPFaABB5YSQzxcUgAT/1UksK
 gDiYt4Lr0U9y8nDuAtX3c01Qv0jhAEcNa4vxMPy5emQn+/sKSxeMU70NYPYROa7wX+rgHwNOrLt
 WiP0ZAVPqgAn6sWJFbwerZTGdTHrQt8wB2slOVoKHSnwDBSbVtBNBMA+ktRSQYMG+lYaW4ethiW
 3Djr7i95FJxP7tI12KP7m3KULdicCzeDhFDkPvnnJgqvX26rRj7gIILLk/S3P09IhCT7KLwz/bv
 YacBS/5E6oAfRbU4zAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX+BQw4op5gfmW
 BA1l3jQWsBZl1CkQ5xbB5W1gYrBwKG0UuT2wbvck5cL7Q5qZRH3X6cbW4UoPQ7w38G/odhTY7Sx
 Nica01bFSpa+OqkHq6joCEAoIMcPorYwinm4JwcHaLVQbqHssHgp
X-Proofpoint-GUID: 7Y104LIpftPP344SvNubAOC45O9r1pmC
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2a2c36 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8
 a=7cBKmxlquBYOhjyftNcA:9
X-Proofpoint-ORIG-GUID: 7Y104LIpftPP344SvNubAOC45O9r1pmC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The driver does not use the ALERT_ output, but it leaves the interrupt
enable register at its power-on value, which enables every alert source.
According to the datasheet these include the conversion ready flag of
the single-measurement mode the driver uses, and ALERT_ stays asserted
until the flag is cleared by a write to the status register, which the
driver never does.

This matters in two cases:

- A chip with ALERT_ asserted acknowledges the SMBus Alert Response
  Address (0x0c). If another device on the bus has that address,
  transfers to that device can fail.

- If ALERT_ is wired to a shared SMBALERT# line or to an interrupt
  input, the line stays asserted.

Write 0 to the interrupt enable register at init.

Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
Signed-off-by: Stefan Popa <stefan.popa@analog.com>
---
Changes in v2:
- Check in probe() that the adapter supports the SMBus byte write used
  for the interrupt enable register (found by Sashiko, pointed out by
  Jonathan).
- Commit message: drop "which also covers resume", the driver has no
  resume code.
- Compile tested only since v1.

Link: https://lore.kernel.org/linux-iio/20261210124656.451705-1-stefan.popa@analog.com/ [v1]

 drivers/iio/adc/max40080.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
index c6946eb6ff5b..e54ef5d95291 100644
--- a/drivers/iio/adc/max40080.c
+++ b/drivers/iio/adc/max40080.c
@@ -41,6 +41,8 @@
 #define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
 #define  MAX40080_IV_VALID_MSK		BIT(31)
 
+#define MAX40080_REG_INT_EN		0x14
+
 /* CFG.mode field values. */
 #define MAX40080_CFG_MODE_STDBY		0x00
 #define MAX40080_CFG_MODE_SINGLE	0x02
@@ -473,6 +475,16 @@ static int max40080_init(struct max40080_state *st)
 	if (ret)
 		return ret;
 
+	/*
+	 * The driver does not use the ALERT_ output. Mask every alert source
+	 * (they are enabled at power-on): a chip with ALERT_ asserted answers
+	 * the SMBus Alert Response Address (0x0c), which can be another
+	 * device's address on the same bus.
+	 */
+	ret = i2c_smbus_write_byte_data(st->client, MAX40080_REG_INT_EN, 0);
+	if (ret)
+		return ret;
+
 	/*
 	 * Use single-measurement mode: the device stays idle and converts once
 	 * per SMBus Quick Command (see max40080_trigger_measurement()), so each
@@ -497,11 +509,13 @@ static int max40080_probe(struct i2c_client *client)
 	/*
 	 * The device powers up with PEC enabled (CFG POR = 0x0060) and rejects
 	 * unprotected transactions, so PEC support is mandatory, along with
-	 * word access, the I2C block read used for the current/voltage pair,
-	 * and the Quick Command used to trigger a conversion.
+	 * word access, the byte write used for the interrupt enable register,
+	 * the I2C block read used for the current/voltage pair, and the Quick
+	 * Command used to trigger a conversion.
 	 */
 	if (!i2c_check_functionality(client->adapter,
 				     I2C_FUNC_SMBUS_WORD_DATA |
+				     I2C_FUNC_SMBUS_WRITE_BYTE_DATA |
 				     I2C_FUNC_SMBUS_I2C_BLOCK |
 				     I2C_FUNC_SMBUS_QUICK |
 				     I2C_FUNC_SMBUS_PEC))

base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
-- 
2.53.0

