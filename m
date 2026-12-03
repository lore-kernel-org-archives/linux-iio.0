Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311250;
	b=23r/ypgRHXz1jwPE3W6qyWqeX6e30C7CRaBfSNIydaZDIZjcvXOzvaxrpzQC6xEHFG4+
	 DXsO8IKRDfewXJ6CDSW/eeOA3XGrXmGvtRtvuXYXoxgd4c9kLYY6/cgLub9ye9Pi2NGr4
	 9todrRIFFRaupfHaCfaANRi6JQtpUy0lsWK5Q2H/S4q4vaA0uDYIudOegHCGQ/8z3Cf2N
	 4LPI7LRtR+87ZCbn5iIHdIK2olkvdmVKB0pdGO7wT8cB6qQO5VoepJnwEmpZmpx+7kjCa
	 1ImCr0izud8ZXQFoOsgIt3ugLxVodfwIVXwZJmqGR7jyn+QecLzIcf54V4fk6CjwZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4NLkd27Sr1Qz/TnbU5aZgwNS8Up55ab8MW4sAXa0B80=;
	b=el796q5CHBepLis5LDSkN/s7/mwUP3kLLAcoAUoZONhophuxOTVB6OK0uvAs8yWYGYAL
	 cT9wFDJiUY3aJZSu/TtHB6x2Ek+FnaXu4GI6JuqftDkKzICI4SJQpPSjvPNhMSS4eMo/H
	 ln6SJXvdmKREVxSKyalEh8b445d3U7RcpmaTzN870AV9w4UX4c/LiWIgVb7ypb9EGuOx6
	 wiTQPBIKT8DaycM4KlY0d436MU7i/jdBGR0ehIVDhZ+QMXPZ0q2iQo6X6DvP9897cD9RE
	 WC/hpcG5IpxAXqJWeHbhMECPf1KZoDwPqMxGBLUmqD1v0pcJLLUEo2OHMNTInkCMAAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=a7bCBPZH;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ueT0D8HO;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F4F60A263F;
	Thu,  3 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F4F60A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=a7bCBPZH;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ueT0D8HO
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtOaq010689;
	Thu, 3 Dec 2026 10:20:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=4NLkd27Sr1Qz/TnbU5aZgwNS8Up55ab8MW4sAXa0B80=; b=a7bCBPZ
	H7eJXBixElBVwsIHiKSTlVs86qVI76UpbpLeZJEImwjJH9ePxnm/5zk5cKxEWL2D
	IWOTGxbGi6Tu8Le5YqZ2tKqoFCtgnPnvIax3eYcAAk8L7gnUTCl9NGCZJA8nkw/b
	MHEz3pmAsKc/Ba5cOaHAdmmPH1ZtFuA/fkMKuUSrh7koxli2uqWKUinKuW0XoWbf
	E2hR0HggB6K4CK0vaW/TD40ZBjWRNuTZWN3yj4ZhOziNcppDjLQM8oUuQv5i2+jl
	OAy45lT0kYzIPAJMfhChiCcHUaPdUMCbsELaxkeMsWfzPDOzc2fJ+MmSC9QBMlGK
	DG6RjWUedMPedFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=4NLkd
	27Sr1Qz/TnbU5aZgwNS8Up55ab8MW4sAXa0B80=; b=ueT0D8HOJbYVv0LP36HRb
	EJjn4crHaPtfn0OXzm5oRBtyNAoOT9yGmoZY7TJzxx7bnoAURKeuxMs45XVqXGaw
	xof0u/IpnOpH0c7GgHi5xZIR63jTmK34VD3O5CVDfRHmRKW3vySL2+3Pe53CxVtu
	z1LBkr56vCKlPQ8/Y8zST5POoVkIjXJYxa2bOA8zqP24qgLxgJzkeCe5DjL5DWl1
	Y/xf1obXqJ1ZVq8NHdqE5w5m69nFW5xXZko8/7p8hTq1PuXdTomjgOxGteu8XNcg
	s6MS2CW6ggf7BIwWFpEu88oQurB9yDvYHS6lhosoNL+ZUdPBv2s7BVpK5/Mtit6F
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a987k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:26 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKPMW058010
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:25 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:25 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:24 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:24 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOt030373;
	Thu, 3 Dec 2026 10:20:18 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:50 +0100
Subject: [PATCH 10/18] iio: adc: ad4170-4: Fix lock order inversion with
 IIO direct mode
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-ad419x-release-v1-10-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=2442;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=xCw7WBpelWEaBhLVNzeD9PPcydEM6HBoj0HUdwIvLwM=;
 b=hOXbiBxdQ6ALEuht5X0Gl6de3e/fJLI8HkDxXERQXad3p5TGFijTpvYi8WITBKN1BWsue6OFO
 4VL3G4DfRFkAuuUqWw7Ucg/KxV1vsyzILh9HzgDMrzC4KGJLMDBaILX
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188ba cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=0cJ1Wp4kORVcG2yNtkoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX4cmtEdqOTpwC
 znfzEL8f3aY8yK9y+RJ53mA9xCTLE8t1jMFC8XO9hjXq9xeDwKPcV7jJcW0KbTOscUue7d2HRCS
 MtonkMZNWjRHhsllBPUY4euQgznlrSuv+X/RRZkL/lMzvSiRq4mjqGfm5c/Nv3Bv2K2AXGgM7jv
 ulotUkp4R3DMvKPT+9P3yZEZ28nk/auzWYIYqoLE/9lhp1lJkqj19r7CY+K+rMXDNXn0IyphOzS
 prNS6wWMrZkIB3xK5iRxWssGez48GItyAR4UskI/EfdHl2ZT3Cr1gPcGZJcDwbCu6rw9kUs70Jp
 oi5rbWPIMNJRwZyQ+WAosH/dRZaqPg4uWtQI54VwOu+EPkakVgUbIkfuAc+ZlDY4Hqe5EAFQt2J
 QjF3K1gdLgDUShFNyVbQPH3m9PG3Djxrf84nZOkMXXzi6KRRRFEU681OH1H/7yAb+GpdvC90Q4d
 AZf6merkgck7akrSRxA==
X-Proofpoint-ORIG-GUID: 2GcyG8Jdv-Cr3R30QH593y08RUj1PKKR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXyxj79kp+H+OF
 LKXJL3dKTyvbLqbvGtx/JBnoo5c+EANFzmW/fKGVbPzTLZM7jxJbrtyHE8VPC6tDmxKU5fBLhlO
 ZUu1bD5ToC2ycBSPOBsU3fCQ9GY92J4ynDVigbhrM5uEcdaFvfdO
X-Proofpoint-GUID: 2GcyG8Jdv-Cr3R30QH593y08RUj1PKKR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

ad4170_read_raw() and ad4170_set_filter_type() take st->lock before
claiming direct mode, while ad4170_write_raw() and the IIO core claim
the mode lock first and then take st->lock. A raw read or filter_type
write racing with a sampling_frequency, calibbias or calibscale write
can deadlock, each holding one of the two locks.

Claim direct mode before taking st->lock in both functions.

Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 25a47fae9ebb..419bef6e16e7 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -882,10 +882,10 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 	 * filter_fs value affects the ODR (sampling_frequency), changing the
 	 * filter may lead to a change in the sampling frequency.
 	 */
-	scoped_guard(mutex, &st->lock) {
-		if (!iio_device_claim_direct(indio_dev))
-			return -EBUSY;
+	if (!iio_device_claim_direct(indio_dev))
+		return -EBUSY;
 
+	scoped_guard(mutex, &st->lock) {
 		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
 			setup->filter_fs = clamp(setup->filter_fs,
 						 AD4170_SINC3_MIN_FS,
@@ -900,8 +900,8 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 					    filter_type_conf);
 
 		ret = ad4170_write_channel_setup(st, chan->address, false);
-		iio_device_release_direct(indio_dev);
 	}
+	iio_device_release_direct(indio_dev);
 
 	return ret;
 }
@@ -1290,15 +1290,18 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
 	unsigned int pga, fs_idx;
 	int ret;
 
-	guard(mutex)(&st->lock);
-	switch (info) {
-	case IIO_CHAN_INFO_RAW:
+	if (info == IIO_CHAN_INFO_RAW) {
 		if (!iio_device_claim_direct(indio_dev))
 			return -EBUSY;
 
-		ret = ad4170_read_sample(indio_dev, chan, val);
+		scoped_guard(mutex, &st->lock)
+			ret = ad4170_read_sample(indio_dev, chan, val);
 		iio_device_release_direct(indio_dev);
 		return ret;
+	}
+
+	guard(mutex)(&st->lock);
+	switch (info) {
 	case IIO_CHAN_INFO_SCALE:
 		pga = FIELD_GET(AD4170_AFE_PGA_GAIN_MSK, setup->afe);
 		switch (chan->type) {

-- 
2.43.0

