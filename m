Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989623;
	b=AkkUFp9gzEoCOVAEouRqtHL8qRY+yz6u4jic4MiH0N50tDOcUG7Ti6eaWWAzlWubVzLb
	 /1kHVMrfrEugY/TJj2FFnAhNexXunG1qL7szfUXECZx8c5ZOSeDO2N7I8Bv8zMqlAn6ob
	 A1jGJLbAsXgLLRAhbD/1OXfD0f75TFu3H8D+VTGw+psZy5NU1N/dVN8y5t4PcQ1ANGlkL
	 lYV8t5SIm3snoUFpIW34woEzLHzCX3O2cLGyPU4/gFKnmnH0ePH7fzaL526d6XU0Ep4Le
	 HTQe3fmVcCMo5AEYN8+cRaxFWQg7Ep5DyQs+an9RetKrVglOrCwvLLFT1Le+hP8lTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989623;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j/SAxuFRSEd+20hmhRLlUGyAqImqN6wN64aqqUNC/mA=;
	b=CSlBzUg2dPN06IaSC9TARJO2FZMX87B6qt2UnSyfJzjSdH3EfcwOM/8mwlL+uGZqmXAD
	 Ou5G9Bt0A57303QseopC+V27ZDXdCRiCOCPRQgmpqf6+Hne3HY5f1OB0AIu3cQJVRlAwp
	 mC63m2dEc3qH1Q0MnUDbG1t30YItd+sh9jEApIGRkkC+h5Hv2t4ky4u4HfyQ/2N2nP9Eo
	 2tETOZNrOrHxH97vkjkteq8nyrKEvIzN66qspFGgGlTTSNzj+MmGN8R++fVWYHxo7qWEH
	 LTnx8Fnj4yF3Iu58+dLv6W6boQ1h/Ng29QI/ge22p9xelPAm3868FpybE47ohD9UVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HA9phYIQ;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=bQofad5X;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4874606A31A;
	Wed, 23 Dec 2026 01:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4874606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HA9phYIQ;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=bQofad5X
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0jCpq3177735;
	Tue, 22 Dec 2026 20:33:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=j/SAxuFRSEd+20hm
	hRLlUGyAqImqN6wN64aqqUNC/mA=; b=HA9phYIQql9EETlNHIZN2hejAHNhYj65
	LNW99/crq+NN0gmc+M0bY28eTJjE+zqeYEk51QyvrCJDv/v/RgA9aPUkxxerL56o
	FYEWJnYEoMgPGDTwKPXryYh21o3XyNICIsPS5gONuE1W+z3QHBlbKkemQShA0Bh7
	ZuyG/Q/t2Cg15LP4p33iFWxKUSlhBPU8Bmk1sLMnw4tvQUp29o3a9o4ns3YUmf80
	WTg+OJMtBoUCXj4iWJ8Qzs7YKozgUZMM49dj8jxtuUHZpoC74AOmTWpD1Df2O7bL
	LlHvVt2fE1SfBMM696+wFJnOgN+ousUg8tlParbPMPP2KoFlrjjlWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=j/SAxuFRSEd+20hmhRLlUGyAqIm
	qN6wN64aqqUNC/mA=; b=bQofad5XiBzdpQ9Vhi8+qb4NF/orY00CuAfNaS65afx
	1Tn2943QYsberg8Olh5ckhEcCNG3ol7YhWQXxfRxbhUkjF9jUu86NgttfRigGip9
	BfZS6DkF31P4SxfVU23OuXkp2SYkn0H6hEYX7GVry10VXpTlgcl2rJratYdbgs2l
	85O8pnrCwV3wEwkS4SM1SRLvpVmnICWu4xmGzsafY7duWpMpFitpmjXCqogSXnPc
	3tgvnWdpJpQrwD3fVg7iMDzK8DvkiuBebF0+kAMYtyOp03T+lk1F5z8/YyFzfLHz
	Dqs0/6jFxNEScHc/B4EghubWe3KTvGG5yIdbiwff2jw==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmrsm1b6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 20:33:39 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BN1Xa3F063196
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 20:33:36 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:33:36 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:33:36 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 20:33:36 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BN1XOlh001238;
	Tue, 22 Dec 2026 20:33:27 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH v2 0/3] iio: adc: ad4000: Add support for ADAQ7980 and ADAQ7988
Date: Tue, 22 Dec 2026 22:33:09 -0300
Message-ID: <cover.1797985718.git.Jonathan.Santos@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNSBTYWx0ZWRfXy/Wym/zkLlZW
 Te6iyu6bRhbtLuTSabfui160t/XEhO8oRPxXN7PFGTybYWkhJs5cK3aWBxrYLbnhTPZPWPs0x6D
 fKnGQ9OJ3mjqxiv68veokVJC8kDDyL4py5I5d+L2r6mLGmgDNPR9
X-Proofpoint-ORIG-GUID: S7tt91Bxv6q9rCesP0tZbbOT8GqbN0U7
X-Authority-Analysis: v=2.4 cv=D9zSufRj c=1 sm=1 tr=0 ts=6b2b24f3 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=VwQbUJbxAAAA:8
 a=gAnH3GRIAAAA:8 a=KqSoC7frpFyJb8hJ0esA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: S7tt91Bxv6q9rCesP0tZbbOT8GqbN0U7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNSBTYWx0ZWRfX2eVAJaRS2dTn
 YByE6cExqrN1UiRCmbh76qQOpGpEdls+5Z/HrcusumiCrgd7jFGBoi2bAmVXM/z3YS+mp8GkD4k
 et5nuMmrvAGkgsXkJKfk1JnoIpoIYrcKR1TQnY28mESy9aVghwvAVJxzrhvxLP3VID416CD0t1A
 Z9BYj/+Xgrf0GY1jHf4NC02hCTWe6qFiAADjP5w/4XlfsGk+8ViSbNdcO+a3ywitn5hhbFSLRTZ
 skguEYSZJaBXzKHNYznXwiS9CimobYW9HUA+FkfCBdowkORn5UZqKn0V3TZpZdfM596g1NXrvIZ
 lgBd7N1+HMdLkMetWvmFAU5ywiDoc7uE6Ibbsc67iapRRjC/0VHG6cdlNjdW1qjTrXAYyCd+EtF
 3GYrmqwi7gTO12ZRlaZJIyEL2QBGdPLsSCoCq5DOzfB34i97GHPXnyFOikCE2MYH1vqDsyq7Thk
 lAEjbH7jbWXBuybUN5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230005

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
adi,ad7983 as the fallback. Patch 2 refactors sample rate definitions
to use HZ_PER_KHZ and HZ_PER_MHZ macros. Patch 3 adds the chip info and
conversion time specs for both parts, along with the SPI and OF match
table entries.

v2 summary:
* Included new patch to replace generic MEGA and KILO macros with unit
  specific HZ_PER_KHZ and HZ_PER_MHZ macros.
* Link to v1: https://lore.kernel.org/linux-iio/cover.1797213543.git.Jonathan.Santos@analog.com/T/#t


Jonathan Santos (3):
  dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
  iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ for sample rates
  iio: adc: ad4000: Add support for ADAQ7980/88

 .../bindings/iio/adc/adi,ad4000.yaml          |  3 +
 drivers/iio/adc/ad4000.c                      | 92 +++++++++++++------
 2 files changed, 65 insertions(+), 30 deletions(-)


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

