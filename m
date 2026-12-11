Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987667;
	b=Yve+EhWKFqTXqH/7G7LYrk9XtaS7w51m/NwQ1ikCovw687EsE6rl4I0Mm5922p+wzflf
	 ynp3J6pDDHMFYN02EYDnBzNsFN7hpz91PC8wI8EABogj6+goVDW//XaJj1bMGwH94R8Y5
	 1/f3FW+0EUroE+QTHEDpS36w83dd0l2JwyQ2LcdW001ytahiyWwoEw7wbhmbvzxA+SrXo
	 vAxm29U7d8JjP0yjq2gwFM3TpBauZStGXJ4BgaUmAx6Np6T5XXV0AroBWoVKOZN0rniah
	 YadY5lXFV2oFLc8wB64Kk7LRYJz+qNCSncm/uAgqotAbPFThWtZw5MwwL4AugXjVknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987667;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nkZNd8I/ipn0nTEclL0fs3FRAUYOHdCLH7yVd8LPBZc=;
	b=s+0u2YnVnxmMCr4WkvbjouBU0ocCyyPbMOlztD4ldWztWTQuzcCVX4cCHZ+OnRq44bi7
	 TmO6Vs0PoYgMotoLQgrJIv6HfGPxUGool227fZMf6sP0ACKnJuNEUFgaFfeiYRb+deROe
	 EYh70189XYeQIZTSWCdWJjN0peXcpYGVeaNCVOVMn30Zm37V3ZXgwRxr2XAizV+QRxmdV
	 AN74j4tPJdUTLIbd/H3jFj0ogUQlWjLChfG6O+00HQ+qQIZK156E4X8/dB/7F0i4+3Um6
	 E6wUtjVPpt/4Em5+NqAmrwW1KdsgAO2VDNRmgPWb2o3Im6/FC7g9rUL+CMiTxcKUWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Pu703LlD;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sMTVudxr;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B03606A31A;
	Fri, 11 Dec 2026 11:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Pu703LlD;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sMTVudxr
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nJoo1385481;
	Fri, 11 Dec 2026 06:14:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=nkZNd8I/ipn0nTEc
	lL0fs3FRAUYOHdCLH7yVd8LPBZc=; b=Pu703LlDPEKahHhyQiag3i42avyqhPfe
	2nV6VYxhFpxW8oQTHjalIAIgg8yt0/UDF4ofiKaKKV/QD0bQipja8lgbOgvAZN84
	nWh+SnjfgVsirrQ1jnfuFMLgb9BuIPNB3ULU7NGiX3kR3r8Ugs7/DIcixPzu67MJ
	kYRYWX5RQQbaj+OMadPtUR3pFrBDXyEtjXUmAGGOyIpT7CnhOZKBatMoDHIHuaVc
	+AWIb/EYk8oJybe4qbPAf+4S4pWrz/eeAwr3NhImY4KQrtCnaw506GFmIkFuK5D1
	yzeSnMDFBX8OxKMTNVztW4U+4K9BjSbmwX/ZU26QQVPaNp+pNMk3Lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=nkZNd8I/ipn0nTEclL0fs3FRAUY
	OHdCLH7yVd8LPBZc=; b=sMTVudxrUrOrOLlCBG5knlOmKIE//JQ0iu2MaPkHmJg
	+NplSKO+I0VPhjLXuVYMkMR8/uo7wIEJvoCaHU0te6/9v8QIy3whpxzIupbqPZhc
	1lXmiuq/xVOVIW2miIK6A893h6ANP+EWK+gl/P1kB14PzLEO/XmqwKWQOHy5rine
	1Gp47uM/JYuFxy+NYeDgwHoOz81Chv/pIO3veeREwVH5zzbOlXUcIYnNgaphjKic
	bfzhvScStQuDLfxTGfAtgGLTLuGYmyx8wBS2vFQlBz85jUhAVMRt+iqPh455zmb6
	KlQ0XaNuf3J0PFm3kOqTP9e7faNWhFZg/widB2a7DmQ==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jfy0m4emb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:14:23 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BBBEMVs056361
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 06:14:22 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 06:14:22 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 11 Dec 2026 06:14:21 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BBBEA8o032674;
	Fri, 11 Dec 2026 06:14:13 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH 0/2] iio: adc: max40080: voltage sign fix and triggered buffer
Date: Fri, 11 Dec 2026 13:14:01 +0200
Message-ID: <20261211111403.442252-1-stefan.popa@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX7YD0VxNXHTtY
 yDaQN5UEljCBBpr21kCJB7C8WBu6eEdlvE9C6iq4jVCj6zerybxY4CuYTdd+WArFEcmnLN86ULD
 ekvR+nzPVzkdZx3G46aooJu77SiaVUr29vqv9M3Xj3jvga6fp693
X-Proofpoint-GUID: nA1-qgJAsQK9wyAtmGsLNWJM7np1dgQB
X-Proofpoint-ORIG-GUID: nA1-qgJAsQK9wyAtmGsLNWJM7np1dgQB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX7+hmdvD6fHG0
 0obVAdiiQlatzpQbFFwtRLA8dwEeltr3mJ71J4VzNyaWBRnF8SIRichjrsZb/DXdUzYj26T3Gpy
 tj+orvFunN+Do7LncfBOb0A5oRq0MvWHj9rwLGzpA6L2Ts0apTyn/JB+iqGMep8dhDevVczv+/o
 L76paiZxmlTn+i/OGAjar/9Rx2fvSzBjLX6Vu4p9Nl4fH+QzxDhiUcGPUlArMF2zuLsGtc2UDyr
 GBbKpRJ780WJ1KsJXgFuX+J90fz5QHsEunetmtvlaBL9A4oNfpoYmw2MvZFH+rwmSI8mon0NyXB
 VGFfR98PpphlYDXsSsyi/kNa7jFUlALVJYk9lQfKj15HdkvtP6lS7uNpy1a83p3xeM51/uunykK
 pUCOXiA/mFq3BNKiCgwTa5E3yOYTgOYzxGmvK8kb2aYW8zY+vyituh1tRgHGCiB4j2UHvotq/Ga
 aBVoEiYio7dvnxHeh2g==
X-Authority-Analysis: v=2.4 cv=UZjE26SN c=1 sm=1 tr=0 ts=6b1bdb0f cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8
 a=6ORhYpXsR5J4YnPt21EA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 adultscore=0 phishscore=0
 malwarescore=0 priorityscore=1501 spamscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

This is the buffered capture promised in the cover letter of the
driver series [1], which Jonathan asked to see when applying it.
Sorry it took this long.

Patch 1 is a fix. While testing the buffer on hardware, the voltage
read back as about 37.5 V with the monitored rail switched off. The
voltage is a two's complement value like the current, but the driver
only took the 12 magnitude bits, so small negative readings around
0 V came out as codes close to full scale. With the fix the same
rail reads codes between -6 and 6. It carries a Fixes: tag and does
not depend on patch 2, so it can go through the fixes branch.

Patch 2 adds the triggered buffer: one single measurement per
trigger, pushed as current, voltage and timestamp. It depends on
patch 1, since the voltage scan element is signed.

The device's own FIFO and ALERT_ interrupt are not used. That needs
the alert pin wired to an interrupt, which the hardware I have access
to does not have.

Tested on a ZynqMP based board with the patches backported to a 6.12
kernel, hrtimer trigger: 100 scans at 20 Hz with intervals between
49.99 and 50.01 ms, direct reads refused with -EBUSY during the
capture, buffer and direct readings in agreement. The highest sample
rates are in the commit message of patch 2. The patches as posted
were also run in User-Mode Linux against i2c-stub.

The series applies on top of togreg. It is independent of, and does
not conflict with, the INT_EN fix sent earlier [2].

[1] https://lore.kernel.org/linux-iio/20260831134334.196359-1-stefan.popa@analog.com/
[2] https://lore.kernel.org/linux-iio/20261210124656.451705-1-stefan.popa@analog.com/

Stefan Popa (2):
  iio: adc: max40080: sign-extend the voltage reading
  iio: adc: max40080: add triggered buffer support

 drivers/iio/adc/Kconfig    |   2 +
 drivers/iio/adc/max40080.c | 112 ++++++++++++++++++++++++++++++++++---
 2 files changed, 105 insertions(+), 9 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

