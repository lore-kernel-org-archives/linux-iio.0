Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657483;
	b=0PpAan4oQ8jUHMCBJH5tikTPXon+kEb5Hr9mJpbI/q0FhlqxtH/qGF0u0/TCL5p+zZiF
	 xamef7ZmTx+w2U1JOpbXpHwzkOKi737x6fTY9lm/8jEO9NS4eRawvHJvPt/BOPZ1rdZWY
	 l2qqCu3Fp8/mxhCQKpPbm7v2/AhKNhiigny/E7iZKSHbrEf0PQaADUOOw+TTeoNI3VaZD
	 Zz1huaIhIIMP+H/HdujhhIdgGLeGMqdOFTApyr1uhLo1nN+Tg8ubyvDCoT+ygcGrcnIAh
	 Sw9Nhlihk7DKbESIbgr2Oqfvwoj69K6fJ6CDtlWCIXC+oR0gqf+P6PJD22kD6FGC1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
	b=1o+Izd3Qf8smpgGgksNzdAtMQabtG3Mp7fRBON2BGjRf15mlXn6Rq6Ko3qdBI1ttDAYR
	 MUVhUwTfb5oIZ9HXpeDTIohHNetzEW3REw8Dzugo3R2eANfuGiB32lj75Z8qcEniBXUnF
	 F9aq/+oUG3yk6PFys3KRLaWIr0hGAXSjE8jRshHiCMcJRd+Ii//iYUo4GQBqXP20o5rAq
	 G5r/1ixY1lqbxezYHaOiSlpmxjTk7DfMPBpxI1tqcIMttTgBIYKbWsM8Dw0CgdGv+xCpx
	 mpxl0ZHRY/90v8clfPmzZtEKgnUSUyoRqsd4urwgZq+sgHy/z4pvfRglwGij0g9Bwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8189F606A33A
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8189F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVInn3728644
	for <linux-iio@vger.kernel.org>; Mon, 7 Dec 2026 15:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Cr
	m1BKFDcU=; b=avKqmkmSNozCQNuSXHzyyubxgrpixi2/j+OXN+bE+4dupUWCwhv
	AbMHsLqEiu4kzR2dbVoJTajVIHblzFONBlZD1OMO2SoeZIouO3btDg5t9DhfKBoR
	c6CQmwIKVubPmRFeqwH3YURnpTyrnoZtDgjVorcwM0aqN0HAmKIWMX+k9RMsW5PA
	jSagLm+HUGtCbxZcdBA9ZuoYt6ndwGO+Y3wbBq260iYko4mtYgK+nMASR70YrL//
	uoG8SmShWvugHR+rDFqeXpYnYGWUvR9NVFtfi5wG27NdCKhqdVFBQNUA5WhpXjCJ
	/NoOTldJ7nAHOnDydc6gAUVG/E5jI0Vhofw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayh59h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:31:21 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so2551158137.2
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 07:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657481; x=1797262281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=aW0XgttEpSstrrUREuRJSSF9ocR48dLNKChturjej2BL7MLxUSqcxItovY/RBoKyFi
         H+6J5mOBIGe/lzmeI/oUghhQMa2Y4KGUphdnDSmEFmeHbttiWJNbERjgA6NDsYd/kgrI
         SIYOxAu32nJoPl8h78ug6K3q/mzaIwu6mEgM9ledERY5F0Hl6XaY9Jz94sHgp3QJR/6g
         p9SdfbdwkOAkHYqnLmtGf1n+kDYH+h6EftYWWBpaP76TBnnhXFmw2iw4cI4Ao3r65ync
         +4yHw4KAW43BFX8PV7D7Mh19BzmobEjlbl2Te7sOPCad9KuI+Gv8qoOAiTGk2QNOYxVD
         rVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657481; x=1797262281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=FjE5WbFq180mdbySI6koZr+Sk2lHDNGEK2ZWqUXUuq8aEBregKfhG1m0gGjeBrO8lo
         BrShEap87QE+sfycdmgZ/2A5Tf44SrodVDm2FSc1Ec9LwQyFR/oEwhCfUdfrYF0Q7mMY
         GOz5fPQUnCgenoa+Q2J8Ubl+87EacW4IJg8IGmB2cJOGFfu7djykorkCV9/7VZqFCLSm
         g9GAC2YWOpXoFwoli250xrHUy4lnnJFzQhqPfQPK9t9foWWeNGKJlz68/6hkNoiHUf03
         IgHEeM9cOFJdTCwlG4s7tEom8xqDKTsJHgLUCp3Xe4TmY92Nyw6ZZuJQYCWQ7t/hS4Xc
         x9BQ==
X-Forwarded-Encrypted: i=1; AL+hErESu2/kavRjosH1aikdjQ+b+Kql7g7p3zs/DGSFVjOiW6Hxy56XO74jkxg2EUksDLTuSs3yOuNqJRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMNGum/fxcp5HKWNsXlisVMqO0iZiQQVfytQS0xA4fJy3IfJi8
	BY9fTSWrTl9XuhzaDkWrf1lh3dDxLnpYeYqLulr1UFjykZ8YKKgvpctVaCXhvUPWdihkES4ROrF
	eVDPzXfRfy837ymr1vnkEjMJxKX+yD/AzXs8Q8v+ID5Bk+8yEAJVaB9oRo9swdfQ=
X-Gm-Gg: AZFdTZd8REwRWzYvf0BITZRTeLxlvNfa9BlhLRUsOIi/mPZB/RDVxzCww6WAcn4Ps0y
	4t4IEOWtW0pplmzCdoS1+TmoDhSMu0I0tq8sASjoxqc7wLU+DA3WG/OCa9MOSacPbTNti+gNjCW
	frraMJrmrcQ8S12vqr50Dk8GJdvcT1I9VUsGYIFXaH+wIIJCvotIDY8CO5ygQVFKw0ldXMAdnqn
	sPVzOvhW3JsC1bLFSgYuiN1DqU814XFseYzbYSTFyiMldE6STHJ6/8hIqHN+A1kjjz71UQ+SzIW
	o/WQdYzqDrCtZexHi8W1BTA0Zh+eGcxUvdQmejQ0SbQ3ZJgcVevLO3PLi1VgwoozOOhlGgSBPvj
	Gp8aKxmu8zbGCNs35gumPyWQhSZVjLrRM2rgwvSJ5U04H4TxGPXLCxIq/NcK7D0u3W0H7ppliaD
	lFTDvsyeSiAiz8URbXo3QbfNRaRyGJxcC0q2jYiXmNv5+YGNHwnsUs14jd6iGRIw==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9567022137.25.1796657480674;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9566964137.25.1796657480154;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm24879907f8f.33.2026.12.07.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:31:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Chen-Yu Tsai <wenst@chromium.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Immutable branch between the pwrseq and iio trees for v7.5
Date: Mon,  7 Dec 2026 16:31:13 +0100
Message-ID: <20261207153113.71737-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX0zGdGNevxJL6
 ct1DJnUdMRclW4TkYkzILHaomqtxinPf6FHPEVW0VJO/EV+5y+IFB6eZYKkwmkwHwEYj99Lit5b
 fy3cZlSO3vkwUo7TQLIxPT9Bkz8Id3d5S2RexFNSFwFUpsSlOox2s9vonbRPaFRtgvEfKOekNYb
 sebnluXg43sQa5kZSTypdnvni3DyqKbg85cGqwBArnvaVj5KEo3WxEaEwA8LXcrmRVqVSTz/T1F
 oIkNhX8Q7ksgOJQ272CPgEzWORtHLVtqTdwa5u1ZKQAh+EprXqgqR8LUoKOaexBWy4jhsT+qqxM
 xSSYC3xXlPWhHKkWdDWfkAYvDk6OVsEAgp4Xv3QW6XEM5thnB4c5xEugyOIbzSlrIyb2H0y3Gd8
 3hW537h6339IZ58MaKGLBQB9mwjqjQntXh70GZfDSX6j+/uvpvoNNb7PyhDz2RYFR08HuN4NjYa
 zoNuqwYaWdOGQtlaGzg==
X-Proofpoint-GUID: GnUq22agpuDxBD-2H28nfE2noklpzsW3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX3CKRZNEU8lgC
 IGqPdtKomU93GYoCrmUBlTkEFdRByvnwRCPHPoLfXPnedbwPkZHFpvJCWyBIy2VvTSqvvSbAb7R
 w4pul96wEXgHlsdBqDaK3WE3sSvWGpE=
X-Proofpoint-ORIG-GUID: GnUq22agpuDxBD-2H28nfE2noklpzsW3
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16d149 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

Hi!

Here's the change to pwrseq enable/disable APIs from Chen-Yu for you to
pull into the IIO tree.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/ib-pwrseq-allow-null-desc-for-v7.5

for you to fetch changes up to 1c045db66390d675dc595e7ec725e1e7bb116d75:

  power: sequencing: Allow desc=NULL in enable/disable stub functions (2026-12-07 16:17:02 +0100)

----------------------------------------------------------------
Allow desc=NULL in pwrseq_enable/disable() stub functions

----------------------------------------------------------------
Chen-Yu Tsai (1):
      power: sequencing: Allow desc=NULL in enable/disable stub functions

 include/linux/pwrseq/consumer.h | 6 ++++++
 1 file changed, 6 insertions(+)
