Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311234;
	b=vjFFo+ZIC+fp7pTMktJJZC+zl1xsVks7k78ePQUY1mZvGtacm96O1UcnQjy/j8AIyWD9
	 a3Qh7492WF/F1KpEO4INWCkq3D+0n4N7Pl1ycbfpn1vWOYNAXMWbIG3UJlV76Ki+8la+g
	 f9fMbX61m+lMcp+wbNI+Vpyvr0L5XqFFXCLXLaNA18pFOab2LauGlZVoUKZWhOi+aiSGN
	 IDYH0hZp4nK2NgeRTh8PiXJdok5d862C+nR9sK8znJOipGCbIcc5jZtbqyUpkMrpiAUci
	 lyw+EScnTEqZ6476V5KaPolSHT2OVZGP6MJL2o1Oh0CXcRaYgq7wWXprlxuMadm1Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311234;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jco7aChv3M/dH6nGuRN4q03whLO/AHDCZrlQeM/aGOA=;
	b=QV/Ff4ouDyS62hbzbVBihexbmq65mrfJKHcY9S97Lqaew6p9O3gyGUfDM5qKopQIYOWO
	 UwC4xBgv1JKgedvt6PwOW3TRV8IrjohjreDKbzPjfpsAinwhASfTFUDBuCL7eAi/z6LNW
	 aW/W85d6OLt1C6Dg4LPBXV7hPqK+xcW0Lcun0fYn+lb3XfzesryCEZowJKamN7WayZ9Lo
	 DLbTkH13SgJlNcEX7dy4vX3sIkTX67U209R1emZd7b9WlEwJA5T0tgfNFEsPUa754+wUh
	 6WDzm5O9ZEZt2i8i0VW66T65J2yjI/h9qoZXFE0Xuve5B7e8AGfXnA4NZ5pkOp4ugVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EFIv3vri;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="U3/+6ro0";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2BA606A683;
	Thu,  3 Dec 2026 15:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2BA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EFIv3vri;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=U3/+6ro0
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtQe7010772;
	Thu, 3 Dec 2026 10:20:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=jco7aChv3M/dH6nGuRN4q03whLO/AHDCZrlQeM/aGOA=; b=EFIv3vr
	iHvELwYFP3vgTkLZA6Zk/UgLRRkw6tQIitC9DZPtBBnegkDO8Y1RtfNK+pAmiRq+
	Xh3QsJZz54NxWgDqVLHtI0naC//vkvR6NKTC0u71oC2pNNGeuvOBsDDa9sm17dfb
	XI0qpVfENiw9AGvAaggaKFjAEN1R8zD/ib6VDMDe4umisTNG1LhxM9bmWqwkyGMv
	faNd5qVfXHE1Bg6XKMlUfo/1xNClcpdLGPzcAu68xhc4iaPvaDFWZjXSLbi57Sr0
	xMxPiuic+dIoYlf/VjS6vOnHToABYP6ZRmauPDr2dBIgvunmvYgnLPUNTOTItGR8
	fQxLe+TlWenWNaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=jco7a
	Chv3M/dH6nGuRN4q03whLO/AHDCZrlQeM/aGOA=; b=U3/+6ro0vrfV0SSITMW0h
	qPldERjKlg/FhNRvzLjX2thLTFBymTwjqL8UJfMbiVbB5RYpevv0nz1wjTDnrSgt
	gptk6Ahs1lgUVXbxC/I+nurhl6HO3LyWEB42nLFY4MnVg72YmUkuJ2yZeCWi8LsA
	etWls1N9+Z8C/sV2fJZyr0YOW1KsLxKyCqSoJC2TNnQ/aAilfJToeJeRnu7fEGjC
	kVx+1BerI/fr3vpXzqaRmZsQnVxxstKETawEMM8ikQ+t8QGbeClgl3iYD7AfOCAZ
	xg+NWEDgRVzirWWLnDWMMbdEfpsWw11/vzslnGRqtNPg6aazfyvSuqoBt3fNngeR
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a986u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:18 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKHcr057982
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:17 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:17 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:17 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:17 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOp030373;
	Thu, 3 Dec 2026 10:20:11 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:46 +0100
Subject: [PATCH 06/18] iio: adc: ad4170-4: Fix voltage bias programming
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
Message-ID: <20261203-ad419x-release-v1-6-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=2696;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Sl5FcBzKbmdV7ESoWiQJW6qJ93KheaTXuJJMcUK0MZ8=;
 b=nQaJNDSlTdpRTbiXaT6pIBLBajJVv2GdyIBVV3JhqVLvoqYZGZ9nLKSBHsUS1fmAbtcUwAX3Q
 7hSfqBTtr+HBe02zegluHbGXENzpSGlVqe67gEyN8uBiFtgPvuWrAk5
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b1188b2 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=noRYoQDjn4yVopYnoY0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX/M/N9HXSbMLF
 D3DZnCaoKs60e3zlASKzmln9mByvZ4clTyLc+ldlGjgV1DYod6LwzpMwCYQtzwCUT5PVUFLw6+x
 kZeBFTXkFYuzVjVjiE7DmkO+P1m8ZdA4kRgxvAerYqFbC8abyWb4vaUkFphSOZUzW11gM9DWb6T
 DefaI1/po8v1mauuqs2u9lX4Nd0eOpLq8WFL8LmTs3wl6ls8l/cV/F4EOhvGGH6ifQEKTvwRNid
 RQKVI0n1Wz/waXj4yAX7GP22j3y/TsSIfF1NEUD7PYvgLlSEcLfeJrphTGgs4eTgLULV0z5Bg+4
 0LdgUuK+FVQEdIvTNMQs45Fmyw412drC6hHksVG+p+lELY7mEwD2CSoeYEA82ONGlyRgUFuFsOa
 h2NPGSp+8YzLWvXjZqb45CBCb/NdjJpCsTwEuV3RI3nIWsJYkXm9z0iLzZeOOP+K7DZkdFisq26
 ygwWjYZLwPknlMvaitg==
X-Proofpoint-ORIG-GUID: sjqIGnXfvajJbbUotFuv2vIhe-oFdl22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX83+TyXFqIgU/
 kdlb8PUK4SUwXmyx9I4Eg+uQlc33mfHvJg8dTBvQYrm3/KV4vp/aTfP/X5Vv4jGi77lQFWTffHt
 b5y2WjmracuqPMcgMq58if3engUrx3IB+2WgBJoS92tfF7PTYnzG
X-Proofpoint-GUID: sjqIGnXfvajJbbUotFuv2vIhe-oFdl22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030061

The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
but V_BIAS is only written while setting up a thermocouple with
excitation properties. The bias is therefore never applied for other
channels, each thermocouple write replaces the whole register so a
later channel clears the bias of an earlier one, and a write failure is
logged and then discarded.

Program V_BIAS once with all the listed pins after parsing them, and
fail probe if the write fails.

Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 9bad480e69d7..f353b630834e 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2114,7 +2114,7 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 					struct iio_chan_spec *chan,
 					unsigned int s_type)
 {
-	unsigned int num_exc_pins, reg_val;
+	unsigned int num_exc_pins;
 	struct device *dev = &st->spi->dev;
 	u32 pins[2], exc_pins[4], exc_curs[4];
 	bool ac_excited;
@@ -2144,15 +2144,6 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
 
 	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
 
-	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
-		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
-		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
-			reg_val = BIT(chan->channel2);
-			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
-			if (ret)
-				dev_err_probe(dev, ret, "Failed to set vbias\n");
-		}
-	}
 	if (s_type == AD4170_WEIGH_SCALE_SENSOR)
 		ret = ad4170_setup_bridge(st, child, setup, exc_pins, exc_curs,
 					  num_exc_pins, ac_excited);
@@ -2521,7 +2512,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
 	struct ad4170_state *st = iio_priv(indio_dev);
 	struct device *dev = &st->spi->dev;
-	unsigned int num_vbias_pins;
+	unsigned int num_vbias_pins, vbias_mask = 0;
 	int reg_data, ret;
 	u32 int_pin_sel;
 	unsigned int i;
@@ -2577,7 +2568,12 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
 						     vbias_pins[i]);
 
 			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
+			vbias_mask |= BIT(vbias_pins[i]);
 		}
+
+		ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, vbias_mask);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set vbias\n");
 	}
 
 	ret = ad4170_parse_channels(indio_dev);

-- 
2.43.0

