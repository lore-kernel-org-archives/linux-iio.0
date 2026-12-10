Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887351;
	b=5QZ9GytNR63FfIPlTvyk14qsktWv5QYBUF520vEZPxcolCUZgeo97c5tbUFBLUH68udR
	 vOYewPeqiLWjzOErYk9gXk3FhLBScsDtUbwxRs4ibJGkUeLmiI/lxRM1gwind1LaxcIWD
	 zIgtcrxV0htCrG1N4qUw1TVXmItomNN/TgLfHQ7ggUfr/SRDj4IDzjbFN6MrZdATdXV9E
	 KwW2cAVMRlwiDV2QGCPPdca0F6RhLqqNuzbMyfA49wA0E08ISBhQ+byB/YNKlLGAVlvLM
	 0giXS6YbFTFcmCzjLXIKc8ExRQASDtkcRu1wJRDwLlGCDhDicjx+/viTWrcmUM0T5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n++ELjmh65/LIShp2ExgojZUvFq3cvDfL9HoTP2fIjE=;
	b=IpFUpVAU7MS1eqYMNfXYMvbQpFLq6Z1JbpKSRvZTgHbComQ98b3hcLOp6gk93oE6fiRh
	 ZuJJvF4IyYbqMn7CXr5QaZB2yombHTICxgLkV7MU1SV/zf38M9iDIHNgncaCZezHM1riH
	 tCqIp3NNIG71KsMoezLw7oBJOxHfmaV+EbLzFe2WOiiFuvToljsNJGcFu2R9SQ378Yj4T
	 RbddLdwHd37Y5nf6rDCTkZTYKwB1k5t4vkE9c7CiUNvqH1Iz+diMAP8O9C5O6rFpD4yU/
	 zSv0bJtSJR5SMRo1hqEChpcDscGzBBYUuewtiT2g5qJDcRucx+c6NA2SLlMBTv59enQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MdAKNvNF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gP9NmRyF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6EA606A327
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MdAKNvNF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gP9NmRyF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3nZfZ3562441
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:22:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n++ELjmh65/LIShp2ExgojZUvFq3cvDfL9HoTP2fIjE=; b=MdAKNvNFCdxBBfoX
	frHfJEoK4I1XRr8n5yC/Ez1JJiL+qbJah3P5/jN9b8yn5q9/kjCGCw9gJADUH93y
	u0wuaGL9+oYt73m37wcDT+jdHl/IAsCWgmR/fXRJg+Y11CFyTOCDa6BeIRjE9JMW
	zGcaT1KJBEiccL3xsfvtTSdp6m0YNtO9VM4j9ryAYk5DXzCA7jL2eZE56py7FNa9
	jMFy4R1E77aHWkeKG729pDGBr4gHbb4zkEn7w21Z16cnV2a00hsE/aTcVfltYjZD
	+LigUMFgwIJcokCORbR4QzrZlc+ISL8M5IWW00OnQR9Vt4Sp+xgrq/mxDnGnjCbS
	ad786w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpt69g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:22:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1419684b3a.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887350; x=1797492150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n++ELjmh65/LIShp2ExgojZUvFq3cvDfL9HoTP2fIjE=;
        b=gP9NmRyFf7aEcKmrn87szui0WxdfJWmhQbv11Kcd3eIggZVf981m3CbEXvGj55c96M
         u8AELfBj2AK7sipV6FaZbVtfJITJQlMwDAMv3JzMLseFhjWInAP62FUu702ZQTtXJNkk
         W9QTx/DpKWXNOEHDLWNONJkfeQgx1nEdsX0WjJFvPJ4tQs348sIohc8kJM3MtBDl2G63
         xNbxVy1Nf/lg8yvDNaR4KIYYwQcg3JEIvwHagBSPPbu0uxhHHN4Q1DfTcW+obzOKftls
         9LDiReMhNgJ8Vs86wtPbm22sxBMg0FnvurWGZrFW7DgPXvd0zXK8wmOfH+hFxr3R5mwY
         yZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887350; x=1797492150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n++ELjmh65/LIShp2ExgojZUvFq3cvDfL9HoTP2fIjE=;
        b=Eo0BNBNGgz1+EUMVgEDQCDe67ezcFiBKjE9r7Elo3hu9F1+mbCirbNrwWlguUOw2UX
         rr2ShjtIzf2qiPC8Sh5napfJ2efKow03rgkPBwkUbrFY7O8oMI1e3UzSk1vMqwSUkisC
         tRx3NZrct1R2PHIIrqo0ntm9iF9zg/SwugIW3fMkLey91h7MTwTp7bxrqcaJV7R8YyM5
         j14SRFN16Uv/+A6e+OF2EPsvu0jgdy7wCZB9BEQrzgFtoB/aUivoPIo5lYjU4wXYRRa4
         58Rrl/bJldGql9qnQ2F/S01PsKScwx6IA7+WOiIBcO1mI/xFmPRv5H8bGM+UyffaSA9h
         7H4A==
X-Forwarded-Encrypted: i=1; AL+hErGIWyrylEec8iqCsVJJVMJjs3E4n1MdyY56QhcgSSIuer1vBlyM8KO5CdxbqdtU7Up5BDrtijDM9z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPN4fW7E7mspAe2ukfcRviF4nMnW42AEAeazM5Gpo0g7boGXdr
	SugMcjrY3S+Uk4tPLpbw44aCia4paW9fKYQRbFAJjPEbkZH77dq21Iox9llv2mmA5rJQJZTzC/g
	RIYjaPERyqBJud5N5/Rfxxaon6TsEFWh08i2RaKmxpYzXGypegR8SFULom1xLtzs=
X-Gm-Gg: AZFdTZdfRdrPUHgT/jqLpeaXNea1ARJs8XEoSG66+xfujWIdP+h/H4+QV2WdhaQEiuL
	25WoINDbaU17h+FO4ua42Vi+ntlt53FtsZaegj6VFUP+/pwh7Ly1ZjHjzN/ljpIVRIyEB0R5/2i
	3Jyp0/CPgy0rv8ygCP6rxJ9P5+NR4WbeTZBF14TATdmbzYWZ640KTgGMS3I8PL6CrmTiNK2SOsm
	GHcdcj89ozgkLjyq+J4fqCKijY0gnykfFGGIz0Y4waXJdVPUZhJgUfI6Qq5/hjfC1F2/PkJ6e4M
	vMR2MTcejQS6ldcoMOkqGI8CLJLaXoR9a6btU05QWEgmbp6MBS1HWxwFFExXRRYot2rft3ULKI3
	oPaXGGGedF+eOZ4iVV+3PynVgSrK/R8/x28EHjpGWDU619H76wo7o6cQwOKgHfHDmBkj1dkJgcO
	bIfCeOZ2nHlcSlb0SrNlGPG5U=
X-Received: by 2002:a05:6a00:2885:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e4fb2cc83emr4574766b3a.20.1796887349883;
        Wed, 09 Dec 2026 23:22:29 -0800 (PST)
X-Received: by 2002:a05:6a00:2885:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e4fb2cc83emr4574752b3a.20.1796887349389;
        Wed, 09 Dec 2026 23:22:29 -0800 (PST)
Received: from quoll (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc76ef70sm3233193b3a.46.2026.12.09.23.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:22:28 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        William Breathitt Gray <wbg@kernel.org>, linux-iio@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] counter: MAINTAINERS: Drop redundant iio list from drivers
Date: Thu, 10 Dec 2026 08:22:16 +0100
Message-ID: <20261210072215.23745-4-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3624; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=/Z3pMq7cuwHORMQVldQ8pplTDBfwhuwvCmrvKm4s+lc=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrGlMoQ4vyk6OCq77MYUII5BoIebGjWlEJ5UT4t
 u5dH/T4yS6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxpTKAAKCRDBN2bmhouD
 1yjwD/9FQ17rOzhNJaijeAQDsfxKvzF+UYiFRZ7xFK3my4xjfgDXkvc6kvQv8NZyd23g3qWzu3I
 Bze4XsyI5ID1XqFxKuyfhugWm/ejTmgdApSZ9iVbPqTta2HH62QKKBHaCTmpmSJDHwE82XWE513
 9NfA2pCuXiJX3TW5NQiCH0awVC8NarQuL8pvuXQSTckv/oWZHO5N3ntmN3pLr36ZYR3ebb/YIL2
 yO0qrN443pXK8U0c4o+UVWgScEB8X7AvYoTTUM88N8cv2X9ebSxwhHh/7+KEB5An9elxVHU4h/h
 uvt5hc48RFolXGiusi5UjRWcVn6rHLbhOEU67c3jNtcRN8jIxWBgYX4xstZXOdOwDA6NReGksOo
 gCIjb1uKQ/J/9X64memkFJNmEdG1iZSfUg3qFAdpifKxui8JBgVbiE4/7c7lAAe7Rpk6iT9Xdxb
 +yBAhfHtzB8kJWFnFIl3Mj1Z2x0ixmClqZkrfGZWqjfedjJu1K8nmVvvsqN4z9Skg5kpz5VWZPR
 cF3e4R7Ci+Sl7naUz5bQDKcDjx2skSfYL99sou5Bo2/unHQ9d+uMystwcY/MBRcuSnoceSbhXQ6
 TbGeGK8BKD07PrMa0nyjeBFtCDz/rDEcabyW+7yXUunyc7rUPS7XAAeo1VW4uaeByJ0Cb41xh7T WZAIIYSvYrcBqeQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX9CPh5vLhdQF/
 MDw36ycj0qUAz8H+xkN33XzRbjU2fQKPM8vn7287FQS9akRVOH8Uj3A/gb042rBQH9LQM0BSN9u
 1S0OtCiOr/5ykQfaivU1P64kGUZiyZ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX4QD/lzLNNYDy
 bv9cRgl6dRCQ0nRjnYW4Gjo2xa2wPz/a6DHzn2LqO7imiK2sArK/XlruSepZqfyS424y6GTQlHO
 5BuYIPv6H8YHyBg26oze2IqqzMvNJBmuYYC4kwI76E6m4fv1paQ4RKaLJHzfHisT4Q0sdTINSs7
 4Gth5NeNZF+Oi+msnb6d3NWI0L6v3PpZBrm9LT61OvF1FbTmMiFRpmvli+BuUfkB5slZTho7C/W
 TuNyOUwZIWrs1AT7J0lwFRC5hyEwH9YZf0bqFdVid5kHLxHkNm7qSCgv8aTk6yZb+0SpxilPkZb
 7kr5AW7DLr+bHdI2i9v7lhJG1/lhUbW1bhA4toEupVgnpuac2/jovqjd6mH8fkGm+p7I5AIps5B
 +UIw5fnLsAcANZf0A0cvag0FEm7wbD24OS+BBuc559FECpfNVX/HTxk4A+zKg0LJwS04Zqg2MUE
 H+5kUV+YVzKdXlB6+Gg==
X-Proofpoint-ORIG-GUID: q29eOpgbkJrtXkB9I-bkDp1Vua4X8ZfW
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a5336 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=JfrnYn6hAAAA:8
 a=sozttTNsAAAA:8 a=IpJZQVW2AAAA:8 a=WZHNqt2aAAAA:8 a=zhV95m_SOfB0adBzs3gA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=IawgGOuG5U0WyFbmm1f5:22 a=PrHl9onO2p7xFKlKy1af:22
X-Proofpoint-GUID: q29eOpgbkJrtXkB9I-bkDp1Vua4X8ZfW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029

Individual driver maintainer entries (not subsystem) do not need to
repeat the generic subsystem mailing lists in "L:", because
get_maintainers.pl will get them from the subsystem entry. They only
need to mention additional lists, e.g. SoC-specific ones, or list the
IIO if it includes any file pattern not matched by the subsystem entry,
like driver-specific Documentation/ABI/ files.

Having the list address listed for each driver entry is noticeable
duplication of data without any benefits.  Better if entries contain
only the useful part of information.  If list address is ever changed,
then less places would need to be updated.

Change has no impact on get_maintainers.pl output when used by tools
like b4, but when used manually the output differs a bit:

$ scripts/get_maintainer.pl -f drivers/counter/interrupt-cnt.c
Before:
  linux-iio@vger.kernel.org (open list:INTERRUPT COUNTER DRIVER)

After:
  linux-iio@vger.kernel.org (open list:COUNTER SUBSYSTEM)

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v2:
1. New patch
---
 MAINTAINERS | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5891bd4004fd..bf1cde20a386 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -250,7 +250,6 @@ F:	drivers/gpio/gpio-104-idio-16.c
 
 ACCES 104-QUAD-8 DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/counter/104-quad-8.c
 
@@ -6983,6 +6982,7 @@ L:	linux-iio@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
 F:	Documentation/ABI/testing/sysfs-bus-counter
+F:	Documentation/devicetree/bindings/counter/ti-eqep.yaml
 F:	Documentation/driver-api/generic-counter.rst
 F:	drivers/counter/
 F:	include/linux/counter.h
@@ -13354,7 +13354,6 @@ F:	drivers/video/fbdev/i810/
 
 INTEL 8254 COUNTER DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/counter/i8254.c
 F:	include/linux/i8254.h
@@ -13826,7 +13825,6 @@ F:	drivers/ptp/ptp_dfl_tod.c
 
 INTEL QUADRATURE ENCODER PERIPHERAL DRIVER
 M:	Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/counter/intel-qep.c
 
@@ -14033,7 +14031,6 @@ F:	drivers/interconnect/icc-kunit.c
 INTERRUPT COUNTER DRIVER
 M:	Oleksij Rempel <o.rempel@pengutronix.de>
 R:	Pengutronix Kernel Team <kernel@pengutronix.de>
-L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
 F:	drivers/counter/interrupt-cnt.c
 
@@ -18617,7 +18614,6 @@ F:	include/linux/atmel-ssc.h
 
 Microchip Timer Counter Block (TCB) Capture Driver
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
-L:	linux-iio@vger.kernel.org
 S:	Orphan
 F:	drivers/counter/microchip-tcb-capture.c
 F:	include/uapi/linux/counter/microchip-tcb-capture.h
@@ -28409,7 +28405,6 @@ F:	drivers/phy/ti/phy-ds125df111.c
 TI ENHANCED CAPTURE (eCAP) DRIVER
 M:	Vignesh Raghavendra <vigneshr@ti.com>
 R:	Julien Panis <jpanis@baylibre.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-omap@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/counter/ti,am62-ecap-capture.yaml
@@ -28417,7 +28412,6 @@ F:	drivers/counter/ti-ecap-capture.c
 
 TI ENHANCED QUADRATURE ENCODER PULSE (eQEP) DRIVER
 R:	David Lechner <david@lechnology.com>
-L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/ti-eqep.yaml
 F:	drivers/counter/ti-eqep.c
 
-- 
2.53.0

