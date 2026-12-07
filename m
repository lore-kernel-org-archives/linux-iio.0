Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656645;
	b=itoKTXNPwwWuPQ/PvKUuXa/r6obSp6S0o1GDxfBYr6ibdHOn4whymH4QybIb4Drph4IE
	 KX6hcGAP1sS2h6MVQEBYB9lrR7H9oO7gJ3VmEp8hG81KSJnVtYaUy+oWaEqvbmxuLumvC
	 +N20yvvslrzrnM2cR2v7cdo+Ms8voytuSvexDws/uQS8vFheuHVZUzKr9LXXJ078z+uiT
	 t9tjV2wlngcgBN2pGu9RchyV7cRzQaVzvvqm39OhiFgpmliG7kzlrLY119lJbeXK7twet
	 vK7xsiUuBZe7YK0rm+iPv4NzL9ZX9MCCNwykugpcqs++ModpO10QEsRMPNXOTJpPiMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
	b=H7+DdSP2APzLLc6jgZ58fz/Fchk6WhtgkCXDqe1yAFHeNMUG0q5I/pxlVLqYTkUcgY+a
	 cF7Tu+nQSQcILBdAgdhIHGj00F+DVM2uu083EXlBHnWCmlKY3bo4OFqSm+84SjvpCvVVP
	 CkaMmgYluE7V48h0sGgxjcg4Uor5VKvHh51BYoPecUlK93Afy1hpKn4AP1tcIr4wmLPIY
	 +mIEeEEM5YOmzM3bTj8iIpBYx4kMInXcisThW1Ji/Z6LRhpHSXdFCgaFjbhw+YsUedbrg
	 awE3CRv1ydwuxHXtibFUSbmbMYv+8HiCZQMDmHVaK2GV76rzciqTRMGqmMirn+iFBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DAE606A691
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DAE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFqDeXQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iynlv+5x
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APp7s068935
	for <linux-iio@vger.kernel.org>; Mon, 7 Dec 2026 15:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=; b=oFqDeXQKj3ESdfLV
	vu47IMBMb5Dpx2qwYyt7B/+1gqGyBl5nc/CuCm1L5ttFN9V9vlRClY3cjzEshcYZ
	JqdJQWYCuO1YycI16Bc1Qq59G1F+T03MYDgxgdDTAbkd39L9h7cVtXZP61MZGAZy
	mChi+ixrngI82RQ+eHo8su1tn2Z5uNwm/799PFw3l6rHANpNEeYQXxIptyHoGnor
	tP+tz8TRNytk/kbjb+MJP0wUI4D4Us6FXJbd+oPx0oihcWFPy6YzlOlYsb8qaR73
	yQxH3w6cOBxYo3p8+3d+2wFRxkovbURPJjUIiNK3CIpTR1YziNDLidkDw7Moo4bF
	7AnFOg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8heef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc36b97a77so336669137.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 07:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656639; x=1797261439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=Iynlv+5x0DcUGe/ilOJf0Zm8JwmBDJ+89/rh3UAp4ISPjjrm9ahy5PoFCdHYuoS6Vr
         J7AruKe8MZkEVGBIVLQwPxBsBKNrHKtP1vHNdRIQT94rYEXANKr7Iak1D6cyKSWU/ZeA
         bF6rdjjYm0qi6dhos/Zm3Yx/uaxVdtRUCHr6tkPqcljw9ffn+/NDUwXjc/IAEtYHMWD4
         PQJ2x/hOVkm/oD4l61JhgpodNV34lMxZ2FQ74SEfXMm7//l4FxvJXY0y9RXpEnGqZNr8
         E9GHyeUBSL1FUh/0Bu4gFa8m12A8/ORk9VvfcCIbOQRm5J92PEVW9UcylNlqmArU+ie8
         ZVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656639; x=1797261439;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hy1VMVgd+rShEQ+JQVDa0RDu4teg/V0mXHC5TJI90J4=;
        b=V7oKrFwTcsKF9f5PXzmwaSoYotZ6oe+cxX3GSM0VZkEzgOhCSoXop8YZJxb7p5nu+3
         njuUb5Bu9F/qp5HwXXGbwmp/GaQ0bf2y6VD/VjkkphtpBOAS3lG7g1ntjyihu9FX/fo+
         BUYkWe4HzxKhyacbltcggOG9q7tWsemzmWIIxjEIrpuQduVp6vFo+RS0AhSg6+RToknk
         OJMb9Cx78U04j+xLG4i0pOrMz6+tYbJNhO+dllxktd+ygXrfX97Xvqc6GoYRZ2MCm60y
         hUeX30uKppSALE4y5Ltk+4EayBnX5LharSdvDTLvWyD0hjh/pxVcBF3F0wb+0cOqSTER
         wFbw==
X-Forwarded-Encrypted: i=1; AL+hErGcgIEf164QUIJCiZ5V4sG6YzakCVJajZpwh5It5cVBsawj7kXGUU+1xlZ7DyD6vqlA+/14UzdiII8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGz3CZ3r6spOoOJ09fd+LHYtKlRG3qIXpWOJ2q6iKixp9cna+B
	ex/89FCTQsvo8Lvriouzu0m5w1aoKVlM4m634+BDyEcNkNEUwj+wkauubMAk2NIEDdvaqZCoRD4
	uVbhO/5kyxNPvgPfGXPsSS1pZ/Ag+DzCDjQWwHPPANENv2yQMLZy0WhZITulCekA=
X-Gm-Gg: AZFdTZc87Yjv0iHUHkWkXlTeHPaoSobEJm5/3HXIXo6DCn5WE+uVAC+AsW4ID/+4zhP
	TN+3b7sWy+EJtTb2OU8BKDzzsbAGtqKCodak0K6JkdKv++qDOdoC32cb9YyNLCXC2a/cj+vrVpY
	ae86IlOGldaf4ic5h8dAVsJjtunCS7Zj1tkXpTO96DLhDPAIPMyTO46RvMkYs74AyziM5FhMGuO
	6OMNTgCxgxQww2c7J8X3Y/NDSEoogF01Uusuv974k4PPyMHtLAIMwQqkSA0q6CnZrUt7RIfnOwE
	JMjbWsAvgl2CGzcjfc8Ss08HLA2D/L3+iR5cG37yup9Byd/yEO16eOsCuCm5B1GuQbDjuxFpgaj
	HQpH0NA5fLnvx/dSuRaCSnS+WkYSPAvNmtE1vJn4teLrNpKYoPix7hZczN7qn9Fv3jqfIRxBazF
	VDCJ7RmsFxjnS+UMOx+SZjKK++tvYsRIbFKUubF+qX45UpEvhRpCsB8RQ1tfxpPA==
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081509137.23.1796656639525;
        Mon, 07 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:6102:3fa7:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7daec810c10mr8081475137.23.1796656638987;
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm23394091f8f.46.2026.12.07.07.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:17:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: (subset) [PATCH v2 0/2] iio: adc: rzt2h: Make POWER_SEQUENCING dependency optional
Date: Mon,  7 Dec 2026 16:17:15 +0100
Message-ID: <179665663201.71065.13161175594880949024.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126081155.501493-1-wenst@chromium.org>
References: <20261126081155.501493-1-wenst@chromium.org>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX1+Nh9rj2vseK
 1mHPf2Ml1dyNuT67OFxnauhC8Eaifjh9AikkCEX4jnY9f7q/pWFYbiG6Nf+/VWc2J6NX9DeHRTv
 Eg0MCkZ0GsMAcVUKlhMZJLdR8BPfPrU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX7bt0Pf6ZjHOP
 eNiK2Acs3GmpY6mAFNFDGnIVKneQu0BEnZc1ZqZ1IPV0Zcb0eii/5fr7hzfZPfO2tzj/5lp8PXo
 btMhpUPVkZddbT8XoswCHgQiJ7QC4Ce2fQsFV2X/AMgl2vCDIe9R/YyQpfvkpRgc0g+cFmjlEAF
 dodTouei77UgfzBaONQTi0a3BdTNwsNndie1RVuCxusLqXdDVKbiajSzdjh9CRlx5ycYBGWYgSB
 1p74mDWqP7s66T4KrySyWI58hFPmzoXf6DXEX77IChyOAUUoM4x8OEgL/bNMUTIt/lnDKsRUndc
 v7H6K/buCOReZwclmscoDhobz1hgQCYJpZWEizipscZzVdo2Wg+1BBIKHxfCbRjlbS+qZ3nti+H
 aSaV40lbHdaJZo8VAKhjEgZnNMRb1NxtLCalOmWDRh0uNMMlm0l7QblLg6cUny2xGcHTDTD62ot
 /7VM1wMtRVGLmHIt74g==
X-Proofpoint-GUID: MJ-uu4vnRoVHsaSgcAlw558EciJZfoJK
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16ce00 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=YwRHuolzgfY85gwJZ54A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: MJ-uu4vnRoVHsaSgcAlw558EciJZfoJK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050


On Thu, 26 Nov 2026 16:11:52 +0800, Chen-Yu Tsai wrote:
> This is v2 of making the POWER_SEQUENCING dependency for RZT2H_ADC optional.
> 
> Changes since v1:
> - Added blank lines before return statements in patch 1 (Bartosz)
> - Collected Biju's Reviewed-by tag on patch 1
> - Link to v1:
>   https://lore.kernel.org/all/20261123113755.3033436-1-wenst@chromium.org/
> 
> [...]

Applied, thanks!

[1/2] power: sequencing: Allow desc=NULL in enable/disable stub functions
      https://git.kernel.org/brgl/c/1c045db66390d675dc595e7ec725e1e7bb116d75

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
