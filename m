Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611583;
	b=xYgtM0sf7oKMhzZ3y1wgXPLQOWV7vweU8b21/b8Xe3apzQUTYzOqoGweeZCQUEYLcrM8
	 N37iR0TsqR5pdsuGCLu8zeJUdzWHaIzVYlZ8ANqkRpC4pD/Z4ud5kp/+/x98oc+ZPLYCr
	 1Qirw0qqnhBunqHN3ZmfgS+oBT2Kgj+1ucqiN4lKcwXlgW+mlF8w8+5FtWpyskFygEAKv
	 yAVi5lTjbiQB8DA0WIUmjs3rWa3mzmHRN5wEpk04v0fLMFuw02K8yv77gpqiwdmvQs8xh
	 r+Waxjrz+Pch/NypUgONze4vMtoARZksAABiuvbExx47DQv0c6fgxDeFcXQdF/EBtYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8zeoKEY54GDsuTkpJSobyyBPEhwQkSxHLZn1ndnyXFI=;
	b=O/5z4AjWIJbuzjYWkcJVDOIz116SC7AkedtQPmh3yU15IIFyF2gtqGD5bPMCxUuVu+th
	 YObtAyeHTW5aKDImzzMX3T5FbFH/u6Bu69gWUIy8RkQMhrZI0HrQFsskw2Nq2yZvOGoUb
	 AsYdTXbkh0JGKifbgRA7YfVBPe9izjtKXhPai296lI2aHo24QXcUzHc7O0qlnnv15KdbS
	 yyuw4Y/YzOfqw8BguFJjFdYSLHH5U6n+y3e/aTl7BXafeV1OUrOgzu0FQqJjtKWPYuYJe
	 5esfTJHZs+r/Lozm1LH82w87Xy/DCgCVdeS2CkeaCuYjzgDrUMm9RHd6LEm8dNyM9CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITob76bD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ereFhkIj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5D1606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 02:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITob76bD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ereFhkIj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706hiN154962
	for <linux-iio@vger.kernel.org>; Mon, 7 Dec 2026 02:46:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8zeoKEY54GDsuTkpJSobyy
	BPEhwQkSxHLZn1ndnyXFI=; b=ITob76bDn0mAiJdmHbjmk8Fpdb6Y0B/xbl1HAx
	svzJT0wzIPzdmYGM1qdU0THgYc1oANkQc1+prsskTjpuVTkKgqTBLdUExbZ83cWQ
	4BxjWcCDjhLkldZVMg5O9WFnIMH008XM/S4JsOaT0Prk/FhCHKZt11ETlFGSCFkS
	zBM3eKRQ0w16WT13TS3f+h1vxxm9xIkxNuRv3Ud/kiwdWBmmMXMeNL/IC62FpZv7
	aqQ8fozeUingjprt7DQiku5QB09DTXbVDukQ0roMXOEuf1cUFpPAAFU+qLqzUvlb
	C88RTabj9BpS/BgrgpZYMamnxFgLd2azQEw4upGTpKGVwdbQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshn52x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 02:46:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so3431657a91.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 18:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796611579; x=1797216379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zeoKEY54GDsuTkpJSobyyBPEhwQkSxHLZn1ndnyXFI=;
        b=ereFhkIjJfk3e+9NSNoZBMcdpvxNBELru+zua8i02nXxX6MDUx51xY1EeOUZzeuZ0K
         UZSP2UsSm3fAN3SJd0tLlL0O4iyz7rGao9RxeDfvGh6VmV91r0+b8WDCZg7SiYgnq6Lg
         sj6fxcHtOi1/9ilPi/XPcUkIaQMdIgBHlPLLb4r5E9Y2PC4ZZznyVJpBAgKCaqNulTIx
         /lEnu2ExWeRr+PfMse9QRK27cOyO2R5gyo4L9ODBkvcjbRexRCrJ/X3vdpy8DvRk3wHv
         nFTXVyLEiQGrXyg3zTdwEOfxqrLKDSIeXobdbm4rkz0g/KrBvLRW2VrgINMuNo1fTaYW
         wCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611579; x=1797216379;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zeoKEY54GDsuTkpJSobyyBPEhwQkSxHLZn1ndnyXFI=;
        b=hQ4kXPXC92Zt5eMyXikh7Vmfl+iWits7MrxdkVr7ZIHCRBpdCqZrpXKHtxHfvtK0n/
         e1xDrgdvHBHwQzOAvwchWdCHmZKI73uV3VDOKHKToeIQYOAUKLQsRaK+IrPH2AFAoOmF
         g5vLSHJTMICVTV9x4ASnLrD4yFFpHCXyA1UEkGHqggoj0tPbSvxNhXZiC0rrw68ECfFJ
         Qma5F3L0VGHzhCGZHCPr9GiuJ6a2QFkIZKuN+h7IEyI4Y1DrLsJz9gnXT4KDkbSQGmkc
         4fJ0Dw+rGsCcowipJqZnpZv8CWoiLrKBItyJgf4GXv+Dvw2ek446G3VIzmtsI6YRPlEg
         da1w==
X-Forwarded-Encrypted: i=1; AL+hErGP8LxJilJ1GMrn/IVkWDLNKMeyZrpKissm/dRw82n1IMPP48QRTSETNm7YKUG/HFkrHhwaFr4VwiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uELOU9DM0Oh4MK2CwDmm6o/l0nnoB8bh6UjyNNFW9dKjDC3zcBB
	EVWWL7pzSf1HX6vcTcGU6Qnc1z5oeGpaMzV0lnAGPexqBra+ZVj7wRegS2ir7lGf8U1YsHCBaN/
	NaEUeK6PrCwMwfShxCATPsd/WhC8if0ithiyOCs8cMQnoBy5I82H18qU3F7ljS7l1nLlDB00=
X-Gm-Gg: AZFdTZcrTYQ1F3c1IRoi8oUbFdahkpMQWNgl3epASxrJoX8S1wlpumIbYLKM+TJuvCv
	Z/6qCuKmncChGFsAkPKiBhGTw5WUfycnicthmWVVAvJZg5oC0dUqFqXAv7maJfMux5WNf9EALGr
	j3eqMKnJntAZkXwgHRqoHeTt/SBftavQ9lUoTOEVIVvqKfMpthjkgfSUss7rAOazH0QzF7sN4Ua
	U7VEPdEXI6LW+tVDgMM3YNISOUCvKF/V95XigCtntxE+BOPdUi+Fz9Ga0ybhijWE+N2ABZJO42W
	iEL5vlFqH1KNiOH1L19UECWn8B73JHiDULVK4R3MZFSRJO/b8sMfdAI9z7exKXZcg6G+q7sM6Sc
	EbhS5HwnLPpUeoPKam6WRS4R2goWpFnEqTqb2TAGTy3cgiRo046xynyuqupjj+lcVnpHKNyrZ8O
	d8l+ylf7miklKNyuPoDGPq5fk=
X-Received: by 2002:a17:90b:2f4e:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b5e06a438dmr8914226a91.56.1796611578445;
        Sun, 06 Dec 2026 18:46:18 -0800 (PST)
X-Received: by 2002:a17:90b:2f4e:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b5e06a438dmr8914181a91.56.1796611577591;
        Sun, 06 Dec 2026 18:46:17 -0800 (PST)
Received: from quoll (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm14192125a91.5.2026.12.06.18.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:46:17 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] iio: MAINTAINERS: Drop redundant iio list from drivers
Date: Mon,  7 Dec 2026 03:46:06 +0100
Message-ID: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=43845; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=nD9cirIwMabGRbCCekTOrXc0QRzShfmXwnPB63sEAkU=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFh3ufb4Oa+/szm/Jo0HMVgjNHYWxpboYP7Y0e
 CV2zxKA1oKJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxYd7gAKCRDBN2bmhouD
 1/qLD/4iaN4JCRb9WajK8Jorj05mIe6r0HtCYulJMLv6PpiGOETJKUj6jxIFV71GpXJXsfgKmph
 wSz5QIRFZYXq63fz8ieM9BRTclg9XN1XaDgWqSLJEHQ15gQHAzPP5TB85Bz63H0ffAvt1OmugMT
 acOLmKckplma9OzYs9Eh2BGQfl1YtCFrJidZymHiuW9gO6QDZKxyZlj1PwFYfQ4BHTul7JmXD9B
 Juu855IdGqy8xdoRODX1dnruA9fX0FEE+13mgdV9K7dLoet7UhpIWQCTx7rKHJZoI9pr3XFVeLW
 Ttu0Y22vC9321UBBTNRETtPQAjxY20F9LVQ8gyD1vSfSjEimNHuvVgiSYyBk0CeZ0xomYuvK3bO
 BW8lSbrSpLk4B6vmrrosCk23OHesUMdxoQLHQOB9ADzwvoWWCmrbY8oCgARVU97misA2luZ3+5h
 9JMKQP02/ulfctv03+wXzYY1lOEH9P2qG6gutOlHEZKxVx9qmyvetkBSsHBxxAQ7wS0wr4GshYM
 r9IoVUJ2Xz3PDSsfYJpyenrcSgQEI+aWWj2na+neli7k9UlbQvmFTIoWqUZn56ZcHgocrz8txpH
 Rux3/iDOtpWrIkxq3AloD4wh2oCDiLgQ2Hzegnsw9+gY5d7qpE45EGB4bIvwSE21bg17ecEAAyO mOgelIbhXc9SN9w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNSBTYWx0ZWRfX9/NiP2X65nXv
 OcFQ8erkN9Xj+BRHYIq9scQvioeJhAI+RFYpOP9DT7yrJJARQ09dZHNwlXgTVbcitCaFnY8zcBc
 4wxLxcwa6JVBIQFQKr9/dgGlR+HsQH8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNSBTYWx0ZWRfX6MOF6vFnZCjO
 Az4LtpzD8uaqZnepnod86T4rL84C7m6Z8BmGDjeTLrS44Dcx8LKJTs/0RNUsqfisvrduqbq4uYZ
 3llsdwLQtQfytkCsjo2ORokSbv/90HXAKEfOulNpw/qPA3KmAOUGmXetk4fkNgBXRMO69n2fDxK
 6/HWIf/i6Ta5ooI0XizN9wNbBTSJ+oSFLkDFMoswga0joBCc7FI3RlgxEOclXlY3Wrkly6UAqm9
 BAqM3gFuBspziowXHUXNp+GgYjFELJ1i0w3m0/b3AV7DIl03ec2cN2vIbKCS5jOkC68sHMGFrzH
 1PUW60yG8PGs/n2zP9mHPTNRxwLjBCZpexqu3xLmlvINU2Rf3ao0qFP3D4DjxNzXjXMze/9fuqp
 j49WJLZMK7YT27lxgBN73lLzt/5edQrrIV0gmbHtfN0ZCYXhilYm5P5csKDP11X+V+x/1bpyLMU
 +TuI97iqZS7LguJ23/Q==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b161dfc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gAnH3GRIAAAA:8 a=H0sDtNJ9AAAA:8 a=8b9GpE9nAAAA:8 a=bUQKSiCPAAAA:8
 a=In8RU02eAAAA:8 a=NEAV23lmAAAA:8 a=UIDv1FBeAAAA:8 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=IpJZQVW2AAAA:8 a=gMGSIIXKAAAA:8
 a=440cDlBIAAAA:8 a=KswcrvPXAAAA:8 a=P-IC7800AAAA:8 a=1XWaLZrsAAAA:8
 a=VnNF1IyMAAAA:8 a=XYAwZIGsAAAA:8 a=sfOm8-O8AAAA:8 a=3-RhneuVAAAA:8
 a=8AirrxEcAAAA:8 a=GYSh3LzNAAAA:8 a=b3CbU_ItAAAA:8 a=yC-0_ovQAAAA:8
 a=PjLayv2rAAAA:8 a=lo7hCSqnAAAA:8 a=zd2uoN0lAAAA:8 a=w7MzM-DPrMIwqfUez14A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=3Uj0md124aP3qaPxLWdR:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=-fHZXUhsFbuwFN3fwQAr:22
 a=OQMbmYj8IeeNKosVW5Ni:22 a=IawgGOuG5U0WyFbmm1f5:22 a=ALZy4FCaHkhl-KKBbpRU:22
 a=d9D1X1bx8dWolqnE4HNT:22 a=Rpf4wqBcZicXa_Um1a_M:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=TvTJqdcANYtsRzA46cdi:22 a=VLVLkjT_5ZicWzSuYqSo:22
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: HjeiNNacM71FsqcH2tu5PFupjr4w6xk3
X-Proofpoint-GUID: HjeiNNacM71FsqcH2tu5PFupjr4w6xk3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1011 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070005

Individual driver maintainer entries (not subsystem) do not need to
repeat the generic subsystem mailing lists in "L:", because
get_maintainers.pl will get them from the subsystem entry. They only
need to mention additional lists, e.g. SoC-specific ones, or list the
IIO if it includes any file pattern not matched by IIO subsystem entry,
like driver-specific Documentation/ABI/ files.

Having the list address listed for each driver entry is noticeable
duplication of data without any benefits.  Better if entries contain
only the useful part of information.  If list address is ever changed,
then less places would need to be updated.

Change has no impact on get_maintainers.pl output when used by tools
like b4, but when used manually the output differs a bit.

$ scripts/get_maintainer.pl -f drivers/iio/potentiometer/ad5110.c
Before:
  linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
  linux-iio@vger.kernel.org (open list:AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DR...)

After:
  linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
  linux-iio@vger.kernel.org (open list:IIO SUBSYSTEM AND DRIVERS)

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 148 ----------------------------------------------------
 1 file changed, 148 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..7d326584fa69 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -454,7 +454,6 @@ F:	sound/pci/ad1889.*
 
 AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DRIVER
 M:	Mugilraj Dhavachelvan <dmugil2000@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/potentiometer/ad5110.c
 
@@ -475,7 +474,6 @@ F:	drivers/regulator/ad5398.c
 AD5446	ANALOG DEVICES INC AD5446 DAC DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5446.yaml
@@ -664,7 +662,6 @@ F:	drivers/input/misc/adxl34x.c
 
 ADXL355 THREE-AXIS DIGITAL ACCELEROMETER DRIVER
 M:	Puranjay Mohan <puranjay@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/accel/adi,adxl355.yaml
 F:	drivers/iio/accel/adxl355.h
@@ -675,7 +672,6 @@ F:	drivers/iio/accel/adxl355_spi.c
 ADXL367 THREE-AXIS DIGITAL ACCELEROMETER DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/accel/adi,adxl367.yaml
@@ -1526,14 +1522,12 @@ F:	drivers/media/platform/amphion/
 
 AMS AS73211 DRIVER
 M:	Christian Eggers <ceggers@arri.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,as73211.yaml
 F:	drivers/iio/light/as73211.c
 
 AMS AS7343 DRIVER
 M:	Chang Yu <marcus.yu.56@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,as7343.yaml
 F:	drivers/iio/light/as7343.c
@@ -1564,7 +1558,6 @@ F:	drivers/net/amt.c
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad3530r.yaml
@@ -1573,7 +1566,6 @@ F:	drivers/iio/dac/ad3530r.c
 
 ANALOG DEVICES INC AD3552R DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad3552r.yaml
@@ -1582,7 +1574,6 @@ F:	drivers/iio/dac/ad3552r.c
 
 ANALOG DEVICES INC AD4000 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
@@ -1593,7 +1584,6 @@ AD4030 ADC DRIVER (AD4030-24/AD4630-16/AD4630-24/AD4632-16/AD4632-24)
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	Esteban Blanc <eblanc@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4030.yaml
@@ -1610,7 +1600,6 @@ F:	drivers/iio/adc/ad4062.c
 
 ANALOG DEVICES INC AD4080 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4080.yaml
@@ -1619,7 +1608,6 @@ F:	drivers/iio/adc/ad4080.c
 ANALOG DEVICES INC AD4130 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-ad4130
@@ -1628,7 +1616,6 @@ F:	drivers/iio/adc/ad4130.c
 
 ANALOG DEVICES INC AD4134 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4134.yaml
@@ -1637,7 +1624,6 @@ F:	drivers/iio/adc/ad4134.c
 
 ANALOG DEVICES INC AD4170-4 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -1645,7 +1631,6 @@ F:	drivers/iio/adc/ad4170-4.c
 
 ANALOG DEVICES INC AD4691 DRIVER
 M:	Radu Sabau <radu.sabau@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4691.yaml
@@ -1656,7 +1641,6 @@ ANALOG DEVICES INC AD4695 DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	David Lechner <dlechner@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4695.yaml
@@ -1668,7 +1652,6 @@ ANALOG DEVICES INC AD4851 DRIVER
 M:	Sergiu Cuciurean <sergiu.cuciurean@analog.com>
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
 R:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4851.yaml
@@ -1676,7 +1659,6 @@ F:	drivers/iio/adc/ad4851.c
 
 ANALOG DEVICES INC AD5529R DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5529r.yaml
@@ -1684,7 +1666,6 @@ F:	drivers/iio/dac/ad5529r.c
 
 ANALOG DEVICES INC AD5706R DRIVER
 M:	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5706r.yaml
@@ -1692,7 +1673,6 @@ F:	drivers/iio/dac/ad5706r.c
 
 ANALOG DEVICES INC AD7091R DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://ez.analog.com/community/linux-device-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7091r*
@@ -1700,7 +1680,6 @@ F:	drivers/iio/adc/ad7091r*
 
 ANALOG DEVICES INC AD7191 DRIVER
 M:	Alisa-Dariana Roman <alisa.roman@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7191.yaml
@@ -1709,7 +1688,6 @@ F:	drivers/iio/adc/ad7191.c
 
 ANALOG DEVICES INC AD7192 DRIVER
 M:	Alisa-Dariana Roman <alisa.roman@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7192.yaml
@@ -1717,7 +1695,6 @@ F:	drivers/iio/adc/ad7192.c
 
 ANALOG DEVICES INC AD7292 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7292.yaml
@@ -1725,7 +1702,6 @@ F:	drivers/iio/adc/ad7292.c
 
 ANALOG DEVICES INC AD7293 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad7293.yaml
@@ -1734,7 +1710,6 @@ F:	drivers/iio/dac/ad7293.c
 ANALOG DEVICES INC AD74115 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/addac/adi,ad74115.yaml
@@ -1743,7 +1718,6 @@ F:	drivers/iio/addac/ad74115.c
 ANALOG DEVICES INC AD74413R DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/addac/adi,ad74413r.yaml
@@ -1763,7 +1737,6 @@ F:	drivers/iio/adc/ad7625.c
 
 ANALOG DEVICES INC AD7768-1 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7768-1.yaml
@@ -1772,7 +1745,6 @@ F:	include/dt-bindings/iio/adc/adi,ad7768-1.h
 
 ANALOG DEVICES INC AD7768 DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7768.yaml
@@ -1782,7 +1754,6 @@ F:	drivers/iio/adc/ad7768.c
 ANALOG DEVICES INC AD7780 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Renato Lui Geh <renatogeh@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7780.yaml
@@ -1791,7 +1762,6 @@ F:	drivers/iio/adc/ad7780.c
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ad8366.yaml
@@ -1809,7 +1779,6 @@ F:	drivers/iio/adc/ad9467.c
 
 ANALOG DEVICES INC AD8460 DRIVER
 M:	Mariel Tinaco <Mariel.Tinaco@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad8460.yaml
@@ -1818,7 +1787,6 @@ F:	drivers/iio/dac/ad8460.c
 ANALOG DEVICES INC AD9739a DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad9739a.yaml
@@ -1837,7 +1805,6 @@ F:	drivers/iio/frequency/ad9910.c
 
 ANALOG DEVICES INC MAX22007 DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,max22007.yaml
@@ -1845,7 +1812,6 @@ F:	drivers/iio/dac/max22007.c
 
 ANALOG DEVICES INC ADA4250 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ada4250.yaml
@@ -1853,7 +1819,6 @@ F:	drivers/iio/amplifiers/ada4250.c
 
 ANALOG DEVICES INC ADE9000 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ade9000.yaml
@@ -1861,7 +1826,6 @@ F:	drivers/iio/adc/ade9000.c
 
 ANALOG DEVICES INC ADF41513 DRIVER
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adf41513.yaml
@@ -1870,7 +1834,6 @@ F:	drivers/iio/frequency/adf41513.c
 
 ANALOG DEVICES INC ADF4377 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adf4377.yaml
@@ -1892,7 +1855,6 @@ F:	drivers/net/phy/adin.c
 
 ANALOG DEVICES INC ADIS DRIVER LIBRARY
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/imu/adis.c
 F:	drivers/iio/imu/adis_buffer.c
@@ -1901,7 +1863,6 @@ F:	include/linux/iio/imu/adis.h
 
 ANALOG DEVICES INC ADIS16460 DRIVER
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16460.yaml
@@ -1909,7 +1870,6 @@ F:	drivers/iio/imu/adis16460.c
 
 ANALOG DEVICES INC ADIS16475 DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16475.yaml
@@ -1927,7 +1887,6 @@ F:	Documentation/devicetree/bindings/iio/imu/adi,adis16550.yaml
 
 ANALOG DEVICES INC ADL8113 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,adl8113.yaml
@@ -1943,7 +1902,6 @@ F:	drivers/hwmon/adm1177.c
 
 ANALOG DEVICES INC ADMFM2000 DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admfm2000.yaml
@@ -1951,7 +1909,6 @@ F:	drivers/iio/frequency/admfm2000.c
 
 ANALOG DEVICES INC ADMV1013 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1013.yaml
@@ -1959,7 +1916,6 @@ F:	drivers/iio/frequency/admv1013.c
 
 ANALOG DEVICES INC ADMV1014 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1014.yaml
@@ -1967,7 +1923,6 @@ F:	drivers/iio/frequency/admv1014.c
 
 ANALOG DEVICES INC ADMV8818 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/filter/adi,admv8818.yaml
@@ -1989,7 +1944,6 @@ F:	drivers/power/supply/adp5061.c
 
 ANALOG DEVICES INC ADRF6780 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adrf6780.yaml
@@ -2031,7 +1985,6 @@ F:	drivers/media/i2c/adv7842*
 
 ANALOG DEVICES INC ADXRS290 DRIVER
 M:	Nishant Malpani <nish.malpani25@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/gyroscope/adi,adxrs290.yaml
 F:	drivers/iio/gyro/adxrs290.c
@@ -2054,7 +2007,6 @@ F:	sound/soc/codecs/ssm*
 
 ANALOG DEVICES INC AXI DAC DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,axi-dac.yaml
@@ -2162,7 +2114,6 @@ F:	sound/aoa/
 
 APEX EMBEDDED SYSTEMS STX104 IIO DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/addac/stx104.c
 
@@ -4134,21 +4085,18 @@ F:	drivers/media/i2c/ak7375.c
 
 ASAHI KASEI AK8974 DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/chemical/aosong,ags02ma.yaml
 F:	drivers/iio/chemical/ags02ma.c
 
 AOSONG ADP810 DIFFERENTIAL PRESSURE SENSOR DRIVER
 M:	Akhilesh Patil <akhilesh.patil@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/aosong,adp810.yaml
 F:	drivers/iio/pressure/adp810.c
@@ -4577,14 +4525,12 @@ F:	include/uapi/linux/map_to_7segment.h
 
 AVAGO APDS9306 AMBIENT LIGHT SENSOR DRIVER
 M:	Subhajit Ghosh <subhajit.ghosh@tweaklogic.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/avago,apds9300.yaml
 F:	drivers/iio/light/apds9306.c
 
 AVIA HX711 ANALOG DIGITAL CONVERTER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/avia-hx711.yaml
 F:	drivers/iio/adc/hx711.c
@@ -4625,7 +4571,6 @@ AXIADO SARADC DRIVER
 M:	Petar Stepanovic <pstepanovic@axiado.com>
 M:	Akhila Kavi <akavi@axiado.com>
 M:	Prasad Bolisetty <pbolisetty@axiado.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/axiado,ax3000-saradc.yaml
 F:	drivers/iio/adc/axiado_saradc.c
@@ -4842,7 +4787,6 @@ F:	fs/befs/
 
 BENEWAKE TF-LUNA LIDAR IIO DRIVER
 M:	Vidhu Sarwal <vidhu.linux@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/benewake,tf-luna.yaml
 F:	drivers/iio/proximity/tf-luna.c
@@ -5016,28 +4960,24 @@ F:	tools/testing/selftests/drivers/net/bonding/
 
 BOSCH SENSORTEC BMA220 ACCELEROMETER IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma220.yaml
 F:	drivers/iio/accel/bma220*
 
 BOSCH SENSORTEC BMA400 ACCELEROMETER IIO DRIVER
 M:	Dan Robertson <dan@dlrobertson.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma400.yaml
 F:	drivers/iio/accel/bma400*
 
 BOSCH SENSORTEC BMI270 IMU IIO DRIVER
 M:	Alex Lanzano <lanzano.alex@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi270.yaml
 F:	drivers/iio/imu/bmi270/
 
 BOSCH SENSORTEC BMI323 IMU IIO DRIVER
 M:	Jagath Jog J <jagathjog1996@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
 F:	drivers/iio/imu/bmi323/
@@ -5330,14 +5270,12 @@ F:	lib/buildid.c
 
 BROADCOM APDS9160 AMBIENT LIGHT SENSOR AND PROXIMITY DRIVER
 M:	Mikael Gonella-Bolduc <m.gonella.bolduc@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/brcm,apds9160.yaml
 F:	drivers/iio/light/apds9160.c
 
 BROADCOM APDS9999 AMBIENT LIGHT SENSOR DRIVER
 M:	Jose A. Perez de Azpillaga <azpijr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/brcm,apds9999.yaml
 F:	drivers/iio/light/apds9999.c
@@ -7683,7 +7621,6 @@ F:	drivers/misc/dw-xdata-pcie.c
 
 DEVANTECH SRF ULTRASONIC RANGER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-distance-srf08
 F:	drivers/iio/proximity/srf*.c
@@ -7814,7 +7751,6 @@ F:	drivers/rtc/rtc-sd2405al.c
 
 DFROBOT SEN0322 DRIVER
 M:	Tóth János <gomba007@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/chemical/sen0322.c
 
@@ -11261,7 +11197,6 @@ F:	scripts/gdb/
 
 GE HEALTHCARE PMC ADC DRIVER
 M:	Herve Codina <herve.codina@bootlin.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/gehc,pmc-adc.yaml
 F:	drivers/iio/adc/gehc-pmc-adc.c
@@ -12313,14 +12248,12 @@ F:	tools/testing/selftests/mm/*hmm*
 
 HONEYWELL ABP2030PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,abp2030pa.yaml
 F:	drivers/iio/pressure/abp2030pa*
 
 HONEYWELL HSC030PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,hsc030pa.yaml
 F:	drivers/iio/pressure/hsc030pa*
@@ -12328,7 +12261,6 @@ F:	drivers/iio/pressure/hsc030pa*
 HONEYWELL MPRLS0025PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,mprls0025pa.yaml
 F:	drivers/iio/pressure/mprls0025pa*
@@ -12429,7 +12361,6 @@ F:	include/linux/hte.h
 
 HTS221 TEMPERATURE-HUMIDITY IIO DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	http://www.st.com/
 F:	Documentation/devicetree/bindings/iio/humidity/st,hts221.yaml
@@ -13034,7 +12965,6 @@ F:	drivers/media/rc/iguanair.c
 
 IIO ADC HELPERS
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/industrialio-adc.c
 F:	include/linux/iio/adc-helpers.h
@@ -13050,7 +12980,6 @@ F:	include/linux/iio/backend.h
 
 IIO DIGITAL POTENTIOMETER DAC
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-dac-dpot-dac
 F:	Documentation/devicetree/bindings/iio/dac/dpot-dac.yaml
@@ -13058,7 +12987,6 @@ F:	drivers/iio/dac/dpot-dac.c
 
 IIO ENVELOPE DETECTOR
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-envelope-detector
 F:	Documentation/devicetree/bindings/iio/adc/envelope-detector.yaml
@@ -13066,7 +12994,6 @@ F:	drivers/iio/adc/envelope-detector.c
 
 IIO LIGHT SENSOR GAIN-TIME-SCALE HELPERS
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/industrialio-gts-helper.c
 F:	include/linux/iio/iio-gts-helper.h
@@ -13074,14 +13001,12 @@ F:	drivers/iio/test/iio-test-gts.c
 
 IIO MULTIPLEXER
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
 F:	drivers/iio/multiplexer/iio-mux.c
 
 IIO SCMI BASED DRIVER
 M:	Jyoti Bhayana <jbhayana@google.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/common/scmi_sensors/scmi_iio.c
 
@@ -13107,14 +13032,12 @@ F:	tools/iio/
 
 IIO CORE KUNIT TESTS
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/test/iio-test-channel-prefix.c
 F:	drivers/iio/test/iio-test-format.c
 
 IIO UNIT CONVERTER
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/afe/current-sense-amplifier.yaml
 F:	Documentation/devicetree/bindings/iio/afe/current-sense-shunt.yaml
@@ -13201,7 +13124,6 @@ F:	include/linux/ipack.h
 
 INFINEON DPS310 Driver
 M:	Eddie James <eajames@linux.ibm.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/infineon,dps310.yaml
 F:	drivers/iio/pressure/dps310.c
@@ -13215,7 +13137,6 @@ F:	sound/soc/codecs/peb2466.c
 
 INFINEON TLV493D Driver
 M:	Dixit Parmar <dixitparmar19@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://www.infineon.com/part/TLV493D-A1B6
 F:	Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -14078,7 +13999,6 @@ F:	drivers/media/i2c/isl7998x.c
 
 INVENSENSE ICM-426xx IMU DRIVER
 M:	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/ABI/testing/sysfs-bus-iio-inv_icm42600
@@ -14087,7 +14007,6 @@ F:	drivers/iio/imu/inv_icm42600/
 
 INVENSENSE ICM-456xx IMU DRIVER
 M:	Remi Buisson <remi.buisson@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
@@ -14095,14 +14014,12 @@ F:	drivers/iio/imu/inv_icm45600/
 
 INVENSENSE MPU-3050 GYROSCOPE DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/gyroscope/invensense,mpu3050.yaml
 F:	drivers/iio/gyro/mpu3050*
 
 INVENSENSE MPU-6050 IMU DRIVER
 M:	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,mpu6050.yaml
@@ -15053,7 +14970,6 @@ F:	include/linux/mfd/khadas-mcu.h
 
 KIONIX/ROHM KX022A ACCELEROMETER
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/accel/kionix-kx022a*
 
@@ -15955,14 +15871,12 @@ F:	drivers/power/supply/lt8491_charger.c
 
 LTC1660 DAC DRIVER
 M:	Marcus Folkesson <marcus.folkesson@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/dac/lltc,ltc1660.yaml
 F:	drivers/iio/dac/ltc1660.c
 
 LTC2378 IIO ADC DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ltc2378.yaml
@@ -15971,7 +15885,6 @@ F:	drivers/iio/adc/ltc2378.c
 LTC2664 IIO DAC DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ltc2664.yaml
@@ -15980,7 +15893,6 @@ F:	drivers/iio/dac/ltc2664.c
 
 LTC2688 IIO DAC DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/sysfs-bus-iio-dac-ltc2688
@@ -16008,7 +15920,6 @@ F:	drivers/hwmon/ltc2991.c
 
 LTC2983 IIO TEMPERATURE DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/temperature/adi,ltc2983.yaml
@@ -16080,7 +15991,6 @@ T:	git https://github.com/linux-test-project/ltp.git
 
 LTR390 AMBIENT/UV LIGHT SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/liteon,ltr390.yaml
 F:	drivers/iio/light/ltr390.c
@@ -16471,7 +16381,6 @@ F:	include/uapi/linux/matroxfb.h
 MAX14001/MAX14002 IIO ADC DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
 M:	Marilene Andrade Garcia <marilene.agarcia@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,max14001.yaml
@@ -16586,7 +16495,6 @@ F:	sound/soc/codecs/max9860.*
 
 MAXBOTIX ULTRASONIC RANGER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/maxbotix,mb1232.yaml
 F:	drivers/iio/proximity/mb1232.c
@@ -16600,7 +16508,6 @@ F:	drivers/media/i2c/maxim-serdes/
 
 MAXIM MAX11205 DRIVER
 M:	Ramona Bolboaca <ramona.bolboaca@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/maxim,max11205.yaml
@@ -16636,14 +16543,12 @@ F:	drivers/regulator/max20086-regulator.c
 
 MAXIM MAX30208 TEMPERATURE SENSOR DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/temperature/max30208.c
 
 MAXIM MAX40080 CURRENT SENSE AMPLIFIER DRIVER
 M:	Ciprian Hegbeli <ciprian.hegbeli@analog.com>
 M:	Stefan Popa <stefan.popa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,max40080.yaml
@@ -16809,7 +16714,6 @@ F:	drivers/net/can/spi/mcp251xfd/
 
 MCP4018 AND MCP4531 MICROCHIP DIGITAL POTENTIOMETER DRIVERS
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-potentiometer-mcp4531
 F:	drivers/iio/potentiometer/mcp4018.c
@@ -16817,14 +16721,12 @@ F:	drivers/iio/potentiometer/mcp4531.c
 
 MCP47FEB02 MICROCHIP DAC DRIVER
 M:	Ariana Lazar <ariana.lazar@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp47feb02.yaml
 F:	drivers/iio/dac/mcp47feb02*
 
 MCP4821 DAC DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp4821.yaml
 F:	drivers/iio/dac/mcp4821.c
@@ -16847,7 +16749,6 @@ F:	include/linux/mdio/mdio-regmap.h
 
 MEASUREMENT COMPUTING CIO-DAC IIO DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/dac/cio-dac.c
 
@@ -17248,7 +17149,6 @@ F:	drivers/mmc/host/mtk-sd.c
 
 MEDIATEK MT6323 PMIC AUXADC DRIVER
 M:	Roman Vivchar <rva333@protonmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/mt6323-auxadc.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6323-auxadc.h
@@ -17260,7 +17160,6 @@ F:	drivers/nvmem/mt6323-efuse.c
 
 MEDIATEK MT6397 PMIC AUXADC DRIVER
 M:	Ryan Brue <ryanbrue.dev@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/mt6397-auxadc.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6397-auxadc.h
@@ -17418,21 +17317,18 @@ F:	drivers/scsi/megaraid/
 
 MELEXIS MLX90614 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90614.c
 
 MELEXIS MLX90632 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90632.c
 
 MELEXIS MLX90635 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90635.c
@@ -18193,7 +18089,6 @@ F:	include/uapi/mtd/
 
 MEMSIC MMC5983 MAGNETOMETER DRIVER
 M:	Vladislav Kulikov <vlad.kulikov.c@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5983.yaml
 F:	drivers/iio/magnetometer/mmc5983.c
@@ -18498,7 +18393,6 @@ F:	drivers/regulator/mcp16502.c
 
 MICROCHIP MCP3564 ADC DRIVER
 M:	Marius Cristea <marius.cristea@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-mcp3564
 F:	Documentation/devicetree/bindings/iio/adc/microchip,mcp3564.yaml
@@ -18507,7 +18401,6 @@ F:	drivers/iio/adc/mcp3564.c
 MICROCHIP MCP3911 ADC DRIVER
 M:	Marcus Folkesson <marcus.folkesson@gmail.com>
 M:	Kent Gustavsson <kent@minoris.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/microchip,mcp3911.yaml
 F:	drivers/iio/adc/mcp3911.c
@@ -18547,14 +18440,12 @@ F:	include/dt-bindings/nvmem/microchip,sama7g5-otpc.h
 
 MICROCHIP PAC1921 POWER/CURRENT MONITOR DRIVER
 M:	Matteo Martelli <matteomartelli3@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/microchip,pac1921.yaml
 F:	drivers/iio/adc/pac1921.c
 
 MICROCHIP PAC1934 POWER/ENERGY MONITOR DRIVER
 M:	Marius Cristea <marius.cristea@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/microchip,pac1934.yaml
 F:	drivers/iio/adc/pac1934.c
@@ -18613,7 +18504,6 @@ F:	drivers/gpu/drm/bridge/microchip-lvds.c
 
 MICROCHIP SAMA5D2-COMPATIBLE ADC DRIVER
 M:	Eugen Hristev <ehristev@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
 F:	drivers/iio/adc/at91-sama5d2_adc.c
@@ -19376,7 +19266,6 @@ F:	drivers/hwmon/pmbus/d1u74t.c
 
 MURATA IRS-D200 PIR SENSOR DRIVER
 M:	Waqar Hameed <waqar.hameed@axis.com>
-L:	linux-iio@vger.kernel.org
 L:	kernel@axis.com
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/proximity/murata,irsd200.yaml
@@ -20068,7 +19957,6 @@ F:	net/sunrpc/
 
 NICERA D3-323-AA PIR SENSOR DRIVER
 M:	Waqar Hameed <waqar.hameed@axis.com>
-L:	linux-iio@vger.kernel.org
 L:	kernel@axis.com
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/proximity/nicera,d3323aa.yaml
@@ -20289,7 +20177,6 @@ F:	include/linux/mfd/nct6694.h
 
 NUVOTON NCT7201 IIO DRIVER
 M:	Eason Yang <j2anfernee@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/nuvoton,nct7201.yaml
 F:	drivers/iio/adc/nct7201.c
@@ -20416,7 +20303,6 @@ F:	drivers/spi/spi-nxp-fspi.c
 
 NXP FXAS21002C DRIVER
 M:	Rui Miguel Silva <rmfrfs@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/gyroscope/nxp,fxas21002c.yaml
 F:	drivers/iio/gyro/fxas21002c.h
@@ -20426,7 +20312,6 @@ F:	drivers/iio/gyro/fxas21002c_spi.c
 
 NXP i.MX 7D/6SX/6UL/93 AND VF610 ADC DRIVER
 M:	Haibo Chen <haibo.chen@nxp.com>
-L:	linux-iio@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/fsl,imx7d-adc.yaml
@@ -20468,7 +20353,6 @@ NXP i.MX 8QXP ADC DRIVER
 M:	Cai Huoqing <cai.huoqing@linux.dev>
 M:	Haibo Chen <haibo.chen@nxp.com>
 L:	imx@lists.linux.dev
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/nxp,imx8qxp-adc.yaml
 F:	drivers/iio/adc/imx8qxp-adc.c
@@ -21487,7 +21371,6 @@ F:	drivers/platform/x86/panasonic-laptop.c
 
 PARALLAX PING IIO SENSOR DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/parallax-ping.yaml
 F:	drivers/iio/proximity/ping.c
@@ -22528,7 +22411,6 @@ F:	drivers/scsi/pm8001/
 
 PNI RM3100 IIO DRIVER
 M:	Song Qiang <songqiang1304521@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/pni,rm3100.yaml
 F:	drivers/iio/magnetometer/rm3100*
@@ -23125,14 +23007,12 @@ F:	include/uapi/linux/fsl_mc.h
 
 QST QMC5883L 3-Axis Magnetic Sensor
 M:	Siratul Islam <siratul.islam@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc5883l.yaml
 F:	drivers/iio/magnetometer/qmc5883l.c
 
 QST QMC6308 3-AXIS MAGNETIC SENSOR
 M:	Jorijn van der Graaf <jorijnvdgraaf@catcrafts.net>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.yaml
 F:	drivers/iio/magnetometer/qmc6308.c
@@ -24107,7 +23987,6 @@ F:	drivers/ptp/ptp_rcar_gen4.c
 
 RENESAS R-CAR GYROADC DRIVER
 M:	Marek Vasut <marek.vasut+renesas@mailbox.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,rcar-gyroadc.yaml
 F:	drivers/iio/adc/rcar-gyroadc.c
@@ -24156,7 +24035,6 @@ F:	sound/soc/renesas/rz-ssi.c
 
 RENESAS RZ/G2L A/D DRIVER
 M:	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,rzg2l-adc.yaml
@@ -24181,7 +24059,6 @@ F:	drivers/media/platform/renesas/rzg2l-cru/
 
 RENESAS RZ/T2H / RZ/N2H A/D DRIVER
 M:	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,r9a09g077-adc.yaml
@@ -24311,7 +24188,6 @@ F:	drivers/clk/clk-versaclock7.c
 
 RENESAS X9250 DIGITAL POTENTIOMETERS DRIVER
 M:	Herve Codina <herve.codina@bootlin.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/potentiometer/renesas,x9250.yaml
 F:	drivers/iio/potentiometer/x9250.c
@@ -24744,7 +24620,6 @@ F:	drivers/iio/adc/rohm-bd79124.c
 
 ROHM BH1745 COLOUR SENSOR
 M:	Mudit Sharma <muditsharma.info@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/light/bh1745.c
 
@@ -24756,13 +24631,11 @@ F:	drivers/iio/light/bh1750.c
 
 ROHM BM1390 PRESSURE SENSOR DRIVER
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/pressure/rohm-bm1390.c
 
 ROHM BU270xx LIGHT SENSOR DRIVERs
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/light/rohm-bu27034.c
 
@@ -25848,7 +25721,6 @@ F:	drivers/iio/chemical/sgp40.c
 SENSIRION SLF3S LIQUID FLOW SENSOR DRIVER
 M:	Wadim Mueller <wafgo01@gmail.com>
 R:	Maxwell Doose <maxwell@maxwelld.cc>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/flow/sensirion,slf3s.yaml
 F:	drivers/iio/flow/slf3s.c
@@ -25931,7 +25803,6 @@ F:	net/smc/
 
 SHARP GP2AP002A00F/GP2AP002S00F SENSOR DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
 F:	Documentation/devicetree/bindings/iio/light/sharp,gp2ap002.yaml
@@ -26877,7 +26748,6 @@ F:	arch/alpha/kernel/srm_env.c
 
 ST LSM6DSx IMU IIO DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	http://www.st.com/
 F:	Documentation/devicetree/bindings/iio/imu/st,lsm6dsx.yaml
@@ -26991,14 +26861,12 @@ F:	drivers/media/i2c/vgxy61.c
 
 ST VL53L0X ToF RANGER(I2C) IIO DRIVER
 M:	Song Qiang <songqiang1304521@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/st,vl53l0x.yaml
 F:	drivers/iio/proximity/vl53l0x-i2c.c
 
 ST VL53L1X ToF RANGER(I2C) IIO DRIVER
 M:	Siratul Islam <siratul.islam@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/st,vl53l0x.yaml
 F:	drivers/iio/proximity/vl53l1x-i2c.c
@@ -28126,7 +27994,6 @@ F:	drivers/leds/flash/leds-tps6131x.c
 
 TEXAS INSTRUMENTS' DAC7612 DAC DRIVER
 M:	Ricardo Ribalda <ribalda@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/dac/ti,dac7612.yaml
 F:	drivers/iio/dac/ti-dac7612.c
@@ -28181,7 +28048,6 @@ F:	drivers/iio/adc/ti-tla2528.c
 
 TEXAS INSTRUMENTS' TMP117 TEMPERATURE SENSOR DRIVER
 M:	Puranjay Mohan <puranjay@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml
 F:	drivers/iio/temperature/tmp117.c
@@ -28312,26 +28178,22 @@ TI ADC12xs and ROHM BD79104 ADC driver
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
 S:	Maintained
 F:	drivers/iio/adc/ti-adc128s052.c
-L:	linux-iio@vger.kernel.org
 
 TI ADS1119 ADC DRIVER
 M:	Francesco Dolcini <francesco@dolcini.it>
 M:	João Paulo Gonçalves <jpaulo.silvagoncalves@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1119.yaml
 F:	drivers/iio/adc/ti-ads1119.c
 
 TI ADS112C04 ADC DRIVER
 M:	Kyle Hsieh <kylehsieh1995@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads112c04.yaml
 F:	drivers/iio/adc/ti-ads112c04.c
 
 TI ADS112C14 ADC DRIVER
 M:	David Lechner <dlechner@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads112c14.yaml
 F:	Documentation/iio/ads112c14.rst
@@ -28339,21 +28201,18 @@ F:	drivers/iio/adc/ti-ads112c14.c
 
 TI ADS1018 ADC DRIVER
 M:	Kurt Borja <kuurtb@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
 F:	drivers/iio/adc/ti-ads1018.c
 
 TI ADS1262 ADC DRIVER
 M:	Kurt Borja <kuurtb@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1262.yaml
 F:	drivers/iio/adc/ti-ads1262.c
 
 TI ADS7924 ADC DRIVER
 M:	Hugo Villeneuve <hvilleneuve@dimonoff.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
 F:	drivers/iio/adc/ti-ads7924.c
@@ -28512,7 +28371,6 @@ F:	include/media/i2c/ds90*
 TI HDC302X HUMIDITY DRIVER
 M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
 M:	Li peiyu <579lpy@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/humidity/ti,hdc3020.yaml
 F:	drivers/iio/humidity/hdc3020.c
@@ -28574,7 +28432,6 @@ F:	drivers/regulator/lm51772-regulator.c
 TI LMP92064 ADC DRIVER
 M:	Leonard Göhrs <l.goehrs@pengutronix.de>
 R:	kernel@pengutronix.de
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,lmp92064.yaml
 F:	drivers/iio/adc/ti-lmp92064.c
@@ -28594,7 +28451,6 @@ F:	sound/soc/codecs/tas571x*
 
 TI TMAG5273 MAGNETOMETER DRIVER
 M:	Gerald Loacker <gerald.loacker@wolfvision.net>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/ti,tmag5273.yaml
 F:	drivers/iio/magnetometer/tmag5273.c
@@ -28609,7 +28465,6 @@ F:	drivers/nfc/trf7970a.c
 TI TSC2046 ADC DRIVER
 M:	Oleksij Rempel <o.rempel@pengutronix.de>
 R:	kernel@pengutronix.de
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,tsc2046.yaml
 F:	drivers/iio/adc/ti-tsc2046.c
@@ -31113,7 +30968,6 @@ F:	drivers/platform/x86/xiaomi-wmi-keys.c
 XILINX AMS DRIVER
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 M:	Conall O'Griofa <conall.ogriofa@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,zynqmp-ams.yaml
 F:	drivers/iio/adc/xilinx-ams.c
@@ -31235,7 +31089,6 @@ F:	include/linux/cdx/edac_cdx_pcol.h
 XILINX VERSAL SYSMON DRIVER
 M:	Salih Erim <salih.erim@amd.com>
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,versal-sysmon.yaml
 F:	drivers/iio/adc/versal-sysmon*
@@ -31253,7 +31106,6 @@ F:	drivers/watchdog/xilinx_wwdt.c
 XILINX XADC DRIVER
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 M:	Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,xadc.yaml
 F:	drivers/iio/adc/xilinx-xadc*
-- 
2.53.0

