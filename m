Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628322;
	b=IeAE0l/enFNS7RZvNdj9bv4K/RubNPGLHRAY3vxtO2DX5kS+r2OVG1Slvlrc6iN8Xt24
	 MDxeLaWRPO5iTTsbcZ2oKQOrjTBa0izZxhwYuWSvDteLy3MgjbtFsQKJkUDTy+ceB6Zbq
	 kUGT0KzqUXusyEsVIQQCgxeEXDvom5852BuYtG2YbmVCndIRGrd4ddQ6VCrQn6OT+HZ20
	 aoxmtSXmyfAeCYf16eNNkR1dLR4+HhA874m4I70Gy0/ZdjD2keRn9cayPZcXV1E6+Mu40
	 F/wtfBcknwyHrbqbw+O9VL9rOcp6To84myK60haqHqrJxxW5f7vkQKmYkSExnmRticQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628322;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aAOJeXo8zdbzPoHpFVNuL/Uc+acdwN5LrBJ9eofQAm0=;
	b=jcTh5boZhtup0edcnKyD5iv0UaDXIozteP7jGUXFj5gGK/36qJnCJiSHN2AWF4/DfiHI
	 Hqv1lImjlfnu+5RyKUzVlqShtve0PFpI+VV/I+ezn2dtBc1ckZHvWGMsa27xvLQYbv6GG
	 SQROMHOXTBt5u4DHjOX6RwbfXiZ1yKtSlX769+IARIWSDjIMfs5D+aL8IP5/p8Sf6hDDu
	 Fp0cnTTkj4/iFMzA3KWGUP71O/PFPQlQq/Pfqe0H7yjCzGnZF6OorehWXR0wrlpznNvd4
	 A/64Ka1zhBUO0T41ctFwzthT0PnRaL8GnltGqyz34QU1AxE33ZUwMHAFG5PIA7RUgnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WVAj4Dq+;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qBwsg1Ib;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F7B606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 07:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WVAj4Dq+;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qBwsg1Ib
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jwWI2057472;
	Mon, 7 Dec 2026 02:25:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=aAOJeXo8zdbzPoHpFVNuL/Uc+acdwN5LrBJ9eofQAm0=; b=WVAj4Dq
	+3X0y+JHj0wBOWrcsNSTRSdGb/GJxeEmWCQqNjW1/TIHcVQsWSTYllBAQ2dVN3lb
	HbMx8YxFg5rLtM0JdLgt+JtlOHeJroo58vxdT++utyxfV7Dd+DIRC+5RpwmP/Ftg
	o6xK5Hzi2x643nQ1ycuuH76khHEyzLolLrzfVNxnoZkwX+52zyk5Fnc+ncDUDI0K
	tyD84IlfaUagwQPBYda5huEJQ9ewhntmvSOVdMEz5bbP9wplJAoc0rsnanAWsFty
	oyh48nU6HkobfUulOT7z66L8TTN1MMnCRKnsFa9hbZ9zV79Hi2bqDaiMqtaiOl1U
	F528oyAv0uwbmeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=aAOJe
	Xo8zdbzPoHpFVNuL/Uc+acdwN5LrBJ9eofQAm0=; b=qBwsg1IbIDjTGux4DWq01
	wmXJ7BBnklTQMANU8Cl8GbpfXC/bMwzkoAbYGd+R4s+m/Hq5NZzAWwU0i71eA3eZ
	QxFrByTXAPyeIVB24Jg1/bZ6Zk8V5gM5ghnNFEN51dkQ00rnjEPa8vX0C9KFiAYF
	GECEty9FU8ZBizYbQkX9G5kH2m615LG9PkKOXlts+MBvZSSSm44SHjbDE1tJXZ0I
	6vqM7C3PgOHqEoh4jN/eJuWYpQzs8zqtSQHsXJTOsoBUr2vtgsqPEJmYrwrdq6fY
	F3XqWiNFzk3dgFi8uuyx+JvNcy9Bm+m/AmsyI2xLhYdZPN4Nfy8lssWQcP/ABYYK
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jd4tmcbe2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 02:25:13 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6B77PCfT050129
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 02:25:12 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 02:25:12 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 02:25:12 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B77Ovpb020613;
	Mon, 7 Dec 2026 02:25:07 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>, <linux-iio@vger.kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>,
        <Michael.Hennerich@analog.com>, <andy@kernel.org>,
        <joshua.crofts1@gmail.com>
Subject: [PATCH 2/2] iio: temperature: max30210: use guard() in buffer_predisable()
Date: Mon, 7 Dec 2026 15:24:49 +0800
Message-ID: <20261207072449.840-2-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
In-Reply-To: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
References: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX7os+m7oXtwx2
 MIweZLq+m7bXBG9zzTmLAA0r17TogaZzsbm+3F4M/uS4kO5DrfZMbmJsnkmNIRml194gsXAiw1C
 7sn2faWPkhEvJFicEPxqcfU/HE8vuihPkbkH7ynsAIVfjSl7szuH
X-Authority-Analysis: v=2.4 cv=Woy+otfv c=1 sm=1 tr=0 ts=6b165f59 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8 a=g9_TQmdFElQ1AcEoJvYA:9
X-Proofpoint-ORIG-GUID: R3eRYVT9jJXO6j0KNrEUV0olxNHGuOKc
X-Proofpoint-GUID: R3eRYVT9jJXO6j0KNrEUV0olxNHGuOKc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX9bNKZWsXXU3L
 bSwEEY+tOQqlm8iBEzswwHEKE5fP55ETwSjBYb9wYZuf6PdiODRD9eBvC3XAZxFB5Wwe6HY9rhZ
 knN+WvRW+FFthCRfVTB4yLdfpiLOpivoqTKI7S79stO1/s3c/hoG8VL7HfxsxqqwJtZGKJmc3tc
 giU4quebXZYwfvyoTQDeJq3klwvi3MrmWmrBSHmIyluTtMis4fL8BxCSWowOCUk3mj3ZkdVdoPF
 e6ysNB/nFGDHpJ7YTSDsJQwty1LbYiKe4ckwjOX8STiP/HydCJZBgMqhj3PSiod4P6lX94Zxiq4
 zA0BJ+Mr1fNxhTwXrGll+8tKoDV1/GrQ8unoFdcT4Cc5MFsPcK4/IU+vxQLJ2Db24uqU/xoCVpw
 rpYb6oD/ZfbN/pL4GWv+ZXjTszdIDoRJPTU07k2CahKcsfoG2hGex5EJRFIsE1+XzI4stqlnytU
 PgxmrUlZr+aqwtCer6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

The mutex is held until the end of the function anyway, so use
guard() instead of scoped_guard().

Signed-off-by: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
---
 drivers/iio/temperature/max30210.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
index b9ab6155caa98..12e6c62d6281b 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -668,8 +668,8 @@ static int max30210_buffer_predisable(struct iio_dev *indio_dev)
 				MAX30210_STATUS_A_FULL_MASK);
 	synchronize_irq(st->irq);
 
-	scoped_guard(mutex, &st->lock)
-		err = max30210_autoconv_put(st);
+	guard(mutex)(&st->lock);
+	err = max30210_autoconv_put(st);
 
 	return ret ?: err;
 }
-- 
2.34.1

