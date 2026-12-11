Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999335;
	b=Y/V+8US4jp5iPzspS2LG/kSdKrBO52cIJg7GmdiZ1G2bYpyivNw4YO8f5sk29w1ZQFXz
	 ao1ISlXd4EMckmAqWeCI2yEhM08HRuOC53iBnvZ0WgqpufpF+A1FFl1rDerX9GB9gVJ3K
	 s/tGU3WzQYlJMnpTbrc+c2c8rJAuAVL30GSb+UJ8AImfkiDNR6mVWQ0Y8q7Ad35uBRefb
	 YmK+nWyKcByTl8wmhjovWb3yaj8Z5XCW4P5vzNFBxppsdLeOdrjzl1IeFd+6Vy536SrsJ
	 gUNXBTOhqW1c0YjvMegqDEk+0JO8Diwt0MGs2rOiZ9cS3NE5d5wXac8JfrqUiQc1oIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999335;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Gdne08Ubb+Zj4FtbBYVSb0ax+XfCzmf70WGm1hFi7P8=;
	b=Qr56g68QycrMwGQRm4n1AksjgM6ZsfL1DKqMi4IRxVsBNbgKwOZD7iU4L0EemAKh5IP3
	 vgW8e68dVqe+looslu6inlws7knH2pMi6LSimUXhAi/ZSQiSF7B6lWdPiL443w0AApHkS
	 9e0YAsZugYYM/aO+8pi3T07prU6YiYmCJgx4nodIbvUf4/9WFnJTzFkOsPTLEnujjplyn
	 DcMokj/9ltAKB8WgPHcYVK+4BdcYM8NMlClH0mDJKmLuUa4DSQEhl9M6nL9UTDMy2Lvu7
	 7EAoTAT/3ZOS6e55dcFsscWjQCI9KzXWHA/rmgKb4NSELrBU7CRAVTFF6E0jzWUIEmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=MmFwiaVF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="ic/VW77C";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B198A606A33F;
	Fri, 11 Dec 2026 14:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B198A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=MmFwiaVF;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ic/VW77C
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDNafa1385481;
	Fri, 11 Dec 2026 09:28:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=Gdne08Ubb+Zj4Ftb
	BYVSb0ax+XfCzmf70WGm1hFi7P8=; b=MmFwiaVFGLqxWSkdxfwTvNq60zGC6tjF
	kgY4Xv5+Gp/HWQIjUvxsecTB5ilRH/CW8TNb9AXvQAKNwzOBg14vDuRntt20Epa6
	eMraMqUf/iiQ5fD+utlZ6iFNIEMwIqBFzJAheKS+568Ub4m2bsVMkCd7a8yqFMfA
	65mbR4yAVGb/DlX97If4/kvgiufXUtdjBAYFS0iTL/ARe2JqzsqH6eG+7hhXBkXg
	4tfXJz3B0bbOhTe+fVePwAXWeimCUkeeulYpLhJ3AsKYmTJ0j2Hlwxl3Qd3aM7Op
	OKYPxFEzPSwhZX/ySGrnWhNXv3NDnRshFGBT9epqNsVSg8BvsTJUOA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=Gdne08Ubb+Zj4FtbBYVSb0ax+Xf
	Czmf70WGm1hFi7P8=; b=ic/VW77C65CnNuUjjNa53qpnwvCyzNcfAPUflykAz8v
	NqAFYyAO4tzQnwaCV+3kWjLwroKYBrou88hQaFAxP2dMSpgnZs8MZgiQ0VPaFlRs
	mhARVJVkXo3I9miImCoLkoMMIc25Dhaw4ddEeq8E75E4IDei1U6rHhO4MtzwizHd
	5NZmEoN2Ltz8XYXtR/xg00+FTvN8XmPhZgiddTkkVTP/rLFoNWxfGB4Dt4JbKpDZ
	F5MFiYmouBtCUuZQJcmsYHIP3YQoCuMqOfEj/jkP6mrt/SSf3eTxQwwrEQATpdgN
	XBxssYlcncYKBPDNLtMXgKit8pWxQwb98/S7u2enoyw==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jfy0m58sq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 09:28:36 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BBESYuB063978
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 09:28:34 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 09:28:34 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 09:28:34 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 11 Dec 2026 09:28:34 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BBESKJ2029162;
	Fri, 11 Dec 2026 09:28:23 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <Michael.Hennerich@analog.com>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <songqiang1304521@gmail.com>, <linux-iio@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux@analog.com>
Subject: [PATCH 0/2] iio: adc: add AD5940/AD5941 driver
Date: Fri, 11 Dec 2026 22:28:10 +0800
Message-ID: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX4CKNGpA79alI
 zruduo4nbqzxsF76eIkAcb4/cGHnDn63HeVdZR3P3evytHMFYhKqBV1XnVRHWUlNWAlLCp/eXyp
 ybFm4+D0+ZVPddBt+pV4IQ+fAfgytYrKjcPPe78y8r9+og9H2Rk/
X-Proofpoint-GUID: 6ciJOnbTziMvWYpNxiV1I730I7XtqHR6
X-Proofpoint-ORIG-GUID: 6ciJOnbTziMvWYpNxiV1I730I7XtqHR6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXyYZUmDoAztWo
 TnXKFvS3VRDOlUnFoOSC4io0RUGl907GQKE82thZ7oiAwW0rrHSk+vg9ru+kFjWjx5I3eoHpKNq
 dc+ENiHOyu2HfyYN6AjAQxX31/JGmvir5OtqYJq4dfJihnOISR3wQfiuH4WFtdLzGtzNrZeJqxU
 0jm2+GKOA4/LvEBkn1+unKoDubW6rwFKrpC5lD5/7dVkTynbwP593RdTQjzNJx1s8vU1fFoYbCY
 MzfomlejyaheH+YbZwF8EoiQm1/TvjIrYnVH1z0Nj5kb+xCzP8/Ek4AZhTXibVIeyVogb7dpr/d
 Ecd6wc49El0scbBqWLQ6rW131Dhvg6WXhcQOlEo3dt/ZDUBnwrpd1LoUHJiZB5AevBkxQuUxAI3
 2BmYJKSL/fvG3UIqTM/b9gm/fPnoF+gd4AhB08isxJzj0NzXPyN0vZZD+5MDZRIgctulrJdLlGV
 catXopPfiKEbrwTRapA==
X-Authority-Analysis: v=2.4 cv=UZjE26SN c=1 sm=1 tr=0 ts=6b1c0894 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8 a=r4_pulKxSLzyeraYyPIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 adultscore=0 phishscore=0
 malwarescore=0 priorityscore=1501 spamscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

The AD5940 and AD5941 are high precision, impedance and electrochemical
analog front ends with an SPI interface.

This adds a binding and a driver for single voltage conversions on the
ADC.

The driver is a forward port of the AD5940 driver written by Song Qiang
for the 2019 Google Summer of Code, which was only merged into ADI's
rpi-4.14.y_GSOC_2019 branch. Song Qiang is kept as author with his
Signed-off-by, and my changes are listed in a [Jem: ...] note in each
patch.

Tested on an EVAL-AD5940ELCZ and an EVAL-AD5940BIOZ with a Raspberry Pi
4B (6.12 based vendor kernel).

Datasheet:
https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf

Song Qiang (2):
  dt-bindings: iio: adc: add AD5940/AD5941
  iio: adc: ad5940: add driver for AD5940/AD5941

 .../bindings/iio/adc/adi,ad5940.yaml          | 173 ++++
 MAINTAINERS                                   |   9 +
 drivers/iio/adc/Kconfig                       |  11 +
 drivers/iio/adc/Makefile                      |   1 +
 drivers/iio/adc/ad5940.c                      | 745 ++++++++++++++++++
 5 files changed, 939 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ad5940.yaml
 create mode 100644 drivers/iio/adc/ad5940.c


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.34.1

