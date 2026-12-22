Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925963;
	b=2s5YPV0nBpE1jw/gZsCa8HuQd7hXfcxeyswGS2zvUKIgZ2Q0N8O8208woOrIvX6HsxQy
	 SFGfNqPklb6AzrR/X1gwUxp3K1JpJ9m36KHw6fKXhKm3pVHixXa3z9RzwX7v2a5X/GRMe
	 5dYKY6rItgwq1DirqV7Aw15zp1ao86SAzi2+TOOYaSgPlwN1Hj20glV2Q4oSyctFLjZd6
	 rrJ9gVSS6csSLgDj952vYerNiWyMkF1xTqX2nA/rx9nlqR34GUF2GCT9O8DZEJQ+RINB+
	 I1a1sVo+cTHeVy4dd8LxA5h2IvqcLwK6QnU6CAyEatl+OrloHLtGACs3vozxImEEOkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925963;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4huAHks6LWy3Sgpl/+v4k4rTT6xYEr2vC/ahalEn2TI=;
	b=qUZHx+aBCJ0/QuFapsAxJACUG9L8L+GQyZnv+ptX4od9l2GskB3j7makIdQvn3BEZF0h
	 GLG/V6Zgt7myKmyQAgN6d3EKFNnoxueqSpKssLBdc+uHjJvjGyfYNpo30Y8YzThC5c7CB
	 98MIDH9FyyqTUSP3CxQJGFgGtqyDCycI133ts89c2aST0o5UAukkIM1oyn1LVHfkECnR/
	 JbgDhZdz7jOylsOPgjQwlsqhVBS7/Tk+/pw5tWBHYfOHHhsSq4sUNzDqO99ePPndSIa5K
	 vp0as3C0MaXAPy6+deCpvOPxPKHHyxb4z+MtLU5EhoT4BTLEMjb1GQhT1Hzvcx1v1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q06lh0k2;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="ZOiXZ/D3";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A18606A31A;
	Tue, 22 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q06lh0k2;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZOiXZ/D3
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM7MRMA1122513;
	Tue, 22 Dec 2026 02:52:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=4huAHks6LWy3Sgpl
	/+v4k4rTT6xYEr2vC/ahalEn2TI=; b=q06lh0k2hXSuL3sptP8fKBUfKq0iiIEa
	iKNSxXVJJXt8k/nwQuHEWU3ax5l3ThcieOoCbmlSa69/6Sd7RImsO1Of6hH7jWd5
	Jjs/3cCh/aqosQb8WrlM4ybjTs4DVBB2hq7cN+jZp/E5XM4M/cqlJBDZR07kp91J
	kS+3MxhttHNddvaZd7KNg8on1pMxA4vDjKyYOxkuF6qegNINJKHmiSNstTrKLRA5
	Q/j+JGUw6SdXJgFf+F4coJXGlFhVBAc5nkSC+7dzfQt2Hyhb+lBbJSpJSFz/qE5Q
	prHJks+SEzSQ7D4yzftWqsesEohEuIhIY/dxAJ5u8jWeecurKW2z/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=4huAHks6LWy3Sgpl/+v4k4rTT6x
	YEr2vC/ahalEn2TI=; b=ZOiXZ/D3A/fv9WpMb55ExcV/fmRBrh7hLVy9s1vlToM
	4msMOuzD9mbpeCYjjIArsMT/ay2NwyDNPATTIO+Cj0dWgrl9koFGtWmXGQX1dGcA
	Wj4j+WE+W9KssYTMwgk/QqtDp88/q3i44f07g85m75yKzwoOY4wMtlvtfF4vEJg8
	m/ZbXvUSvtIJ7cK8mp/YR9aZWvhORZMfKTo4JFU+DU1RHNWF5KWPlAmnKI1yqJ6V
	ve82IKgaTK5saSoxtx+ZWKXL5+NI/Z/IEHNnc4z14ZoFCgl4SNUcAOfaqrVdeVsJ
	FDbF4/JX2Phn/7j+y1UeR0GFMttJhBcyRv+U20FIIgQ==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmrsg461-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 02:52:40 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BM7qd6t004684
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 02:52:39 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 02:52:38 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 02:52:38 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BM7qS1G031798;
	Tue, 22 Dec 2026 02:52:30 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH v2 0/2] iio: adc: max40080: voltage sign fix and triggered buffer
Date: Tue, 22 Dec 2026 09:52:18 +0200
Message-ID: <20261222075220.294452-1-stefan.popa@analog.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3joIxGicRGoa
 OWcwq28tbc2dVqaccecLB5MHc+v7Xmqz11tLinivco4FXVkt+2oMRF9oLD03/w1cXNEcIxqTtOS
 qjMOnxXBF9075UadjptYLXwApS1x240+Wi9MPIAvoIEfgo56AioD
X-Proofpoint-ORIG-GUID: qQcD1Nl6O9M8suh7pFtWW9NedEdnLSvI
X-Authority-Analysis: v=2.4 cv=D9zSufRj c=1 sm=1 tr=0 ts=6b2a2c48 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=VwQbUJbxAAAA:8
 a=gAnH3GRIAAAA:8 a=bDsjKosYT55Rqa1LhZ4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: qQcD1Nl6O9M8suh7pFtWW9NedEdnLSvI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX/mpKKuYc0Ipn
 DCiE3hsXYorBcMHeE+SpnviOqz3bv77cf4L4UL0/qyTx5KSLPZZaVYlW9hTOGaSJwZWFGl0Cvj5
 fU/P/o+Lk8kHnITjiEo7oZhmwTXhBOxVkcVm7UAODYXB9pEpsH+2m95n/M4d3xz6173Btt9QBxl
 akWCPgNk1f+jvofjalgKXAfaN0Z+YWAKSxPovAjt2xjbYhEM9kxonOrPiZ/iMYLSg4tqZmburT2
 wT9aTL9MX3HjjVP9xskhKrPiv9ifi3YpdymTf9mJsJlCPfzBYniU4RdLJTDtYD6jPwFyzbrAo5N
 TzbWkaxq/0YnjxbpTPz+U8WiWAeeLpoOm3OBK93UweHgPeXAP4L1P23YzLBGDLLFflCEQwFedYf
 Lc868I88poCo+EYDqUsOwcc/YEWzInU1ORpSeRvWoiH6GGjuPHNko93Qnqv5UQ9CFHnUt63dlGu
 0HRq32NMGR4P44MFvCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

This is the buffered capture promised in the cover letter of the
driver series [1], which Jonathan asked to see when applying it.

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
rates are in the commit message of patch 2. These tests were run with
v1; the v2 changes are compile tested only.

The series applies on top of togreg. It is independent of, and does
not conflict with, the INT_EN fix [2], of which a v2 is sent
separately.

Changes in v2:
- Patch 1: use the same wording for the comments on the current and
  the voltage fields (Andy); add Nuno's Reviewed-by.
- Patch 2: drop the unrelated conversion to a switch in read_raw()
  (Nuno).

[1] https://lore.kernel.org/linux-iio/20260831134334.196359-1-stefan.popa@analog.com/
[2] https://lore.kernel.org/linux-iio/20261210124656.451705-1-stefan.popa@analog.com/

Link: https://lore.kernel.org/linux-iio/20261211111403.442252-1-stefan.popa@analog.com/ [v1]

Stefan Popa (2):
  iio: adc: max40080: sign-extend the voltage reading
  iio: adc: max40080: add triggered buffer support

 drivers/iio/adc/Kconfig    |  2 +
 drivers/iio/adc/max40080.c | 96 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 95 insertions(+), 3 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

