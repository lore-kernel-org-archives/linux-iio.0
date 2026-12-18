Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584727;
	b=NTixZkxEhghpqQ3c0UV6UmwJ7lchjnw2TdBwYTz68If1WEiP8c298UE275lCSWsf1xec
	 TDI9fmaSUaQ0huzeHl06+oW4MZsdJqd7Skuar/BEYF6GciSHuY34TyEmUX1lQvy3bm/VU
	 ewL6uKg7sl6GEtdC6jT6v+G7yeZeVAtqXQhzSYwewkN0Dhr5pdxFmXCSCv9kJ5I1BeI6q
	 7yBeQEEPLfKLtzgoK3F7CkY3bB+j9laYODjSa/8pEUg4HHX++7v4IvXPzhRD2yo61Yqao
	 JO1cApMfAB7QoFW+ph0bAuR4jJ/F8nsE5Ev5fdGZ1NVBNzB3SmLcpbKnxZvy9eCArbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
	b=DBXeitnIHArQf97f+ie7ZsD5up8PQmRY8S00F412w+jfZRR99sCavNmAm9vn4hC2DZOx
	 C43l7lUuVwHXocDhI7ZEb1bV7wGXu5tHrKwCjtnp93Xn4+eANiG2tJlKWaoN8HiNGoYMI
	 FhT9yUFT78+OHj6N5OiRY2GuoHV/H7DRyv42W/Ln2ZOxHxEFGcPLpbU/QCehaZBk3LI4+
	 8Pttx17nEz0YNrWH6YTSF7AsefsUDoF7REjwdUDkGSvfpKj5YiDrkhWzMjCNrre8mkeuH
	 tjDp7m++g6Ebu3vlWSXfeWoLDPrbFKNppjHXkfKn1Pa2hHuIslzN3YDuwkc2beZdfJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhG7kRu1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isaoSAwV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BE4606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhG7kRu1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isaoSAwV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QSf72018270
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:05:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=; b=OhG7kRu1w+rAY+zD
	bROpZCdXGmWARcZR2VurRyn6gRP8fJ3QQ7+PtrKbPLYZrLO9uKUNKWhzXHcatW2X
	6HMU5ontu2MX44JmHPKYL5MU+vxJ7mtvaQch8Q1DwfbBwNd/pqCG5TRijQIdVIjs
	MIAkeGFLMuHF5HAMZsPJtmyjBrctrmnN4BWtOmRziRysuPFg0DcFGUONq/A/1PE8
	p4cqYeV3CxwqGEMXnUix7ARU7q0tI367RwEHSIlQhP3xKat6DZ+sNtJJMgRGAL+W
	oublM1XI2csBvhU6nV2O4ampj6+FCZJnB11h0REL7XAdlQtTnMGQPuOXUTTefS7g
	RhVvjg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aav6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:05:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso21586185a.3
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 01:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584726; x=1798189526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
        b=isaoSAwVBU+MiVzEgMyVnhyl7/L4yLHBXF6yT2/nU0CiQ0r+YBGwVMBQQWygtfNEmh
         o9wWulCP77d1O811shqgsGdoYvcHAYun37UdPPZ/YCqr1/f1YH00/heU9ddTS+JUzaX+
         o8YagSHWnKEK9o2COFsGEuln/+nC4T9g+W7ORbj4Mc4m6TGSU5tO6s3Ejt4LQX2sXOD9
         kt3NT9nj078Yot6//3zW2LTBZKZWhFI4dYqqpCgRahZm6SnlKLyvRXedHUwy2egLegje
         k4bc757CsR5X2tHxoP27JcqhiiXiSAut5qI6MfSzkabOwTb8OJ/clQY839FnchdGdkYO
         Pt7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584726; x=1798189526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKqeSaYHlC42c2uyE6nC6XgnDXa5WWY2WGOhIpdIEEc=;
        b=gUW2PTqp9isRoRfovqn3T/xZF0MipaL+3a8GazJf69ftGL4O3xKB1Rgpr9PgabPa4S
         altWgp9iIIrEsWEV1LuyBTaqkIQ5oBudy2ckutWkyjtidowUBEqh+L9fAtz9mbtuYNgm
         PPw6FvhjhfmieqpEznrYI+Lka7eWE+4VugPRjmzlYNyAVa13VfnLd0fAhWvphniGGJZ/
         3dOAo4WAlO4SbHBOyqzIDblgXPZXTbn4QzkV98fSOIFBaGdrZmiWMHG8uZ6UgRWQsiLO
         Hb0Un0OFJ+yNSgz/3itK4ddq4TWU7BXlza4CLv+yhdMvJBDvPsCoBOJNg+MH7ZeIJ4y5
         j2cQ==
X-Forwarded-Encrypted: i=1; AL+hErGblqaIxOsUenQKfFnoSwZIP/s/J7oQ33N8wnGu5r2YrdiKUJRb+OJYTvn3DxssQAuf/jH6HXBB5Y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDOzpw+sQEy6lZR5doqsS8acXU1nwmEBNCF9Ax1hqeNHXxxxgG
	qBMJVuJRDSipq5Me5uUBG6/Mu0T/55hEJK6DNWSElvV87wUXnrSl3XDrK307WCSoWc/iJOc0fim
	CAsWzi/tUSQTmC+Eiq3qhKgaOWxcxMxWA/1bd8ndspV8OG1EI0gMtEvX0EhP0uuL2yM9XD8w=
X-Gm-Gg: AZFdTZdc0kRRjlXvY/srnSxtXiWqvEW/mcSgXMh1X5kIlfGzJYPdzVxWEwES5VVeZMq
	dSYNk5RfKTNDlWLnUPSwgWA+bWTxkQ5KwlxsCv72eoi5DVL0ZeOQt7cRxcTvkq4AsA1PiXXvlaU
	R3RogfqtjoMNwY22bg6fDZshv7K80/LIrOL/9l1Hzzmv4BEb45Du6OXX4CcgulLWWOumrwhcp1d
	mNce2Q6xdHQG3n+VmiQpXnMYRFaXunuDqsxL986f6x1O/YnPC2oHgpgx+MIL9XVRrMllUU5JT1j
	tvSMX87zZF/S3mqoIOTV9fU8II68wrhjdkvoaceXXhLDi4RB/5reO4KGbxgWnZgR34pO/4KOjfq
	OX/XH94R3ev3zHb+g4EsNiHIhiRfXS2yQ0RqiGye/PGwokCq5lXlvf3SBOzRKqKJb2uNu0MjlrP
	3B8XrWlA==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr930547285a.5.1797584725437;
        Fri, 18 Dec 2026 01:05:25 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr930541785a.5.1797584724891;
        Fri, 18 Dec 2026 01:05:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2512275a12.23.2026.12.18.01.05.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:05:23 -0800 (PST)
Message-ID: <64f92e6e-7ae7-4b86-a861-2cdb501d93d0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:05:20 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iio: adc: qcom-pm8xxx-xoadc: use
 devm_regulator_get_enable()
To: Paul Louvel <paul.louvel@bootlin.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24f756 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=qYEeAvJ-i0mowTDxDswA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX7TQYZxLelvJO
 rdWDXEvadBG5UE3hKn7w/raGXtaMyHaeNxVaRBk7zY5aZ723jl3WXwLDaDP5uiJQWn21awSfduq
 zUlfIPJovx4BO6U/Zs49xFq/CpxeAcg=
X-Proofpoint-GUID: 0-IPiOpZBI7QdjSaMsIH0AtuGs_wmarK
X-Proofpoint-ORIG-GUID: 0-IPiOpZBI7QdjSaMsIH0AtuGs_wmarK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX/V0uhGEG2ogb
 JZhrCtrbGKeVsqRcD0x1aJ++/2oMgXv72L3eJGEkrTl4yhguK0OjFptUvNTrNefoSNxRDUvU63P
 uWJExh8zJARg2lqaG6QCK5AX5DFI4gnhKW41R2VxZXMne0ckzTkccxs3U6YksyOJFnSiCgHBNXC
 f49kzsfIw0wYQ1TT5/OVEnaj063MVWROC4i/6hYhjfYhTpj+KgkMAscnD3p0+Whlcc1bMtHJ3ei
 4emGRuJhr2rp7/koFe3gHE52sGsOG50FVVDILy+gNYOwZEsxp9IsUIBG9fVvTi6zXqiaRaYphM4
 iTIouFZy0SjydZH+zBrivNb6z2evnYRTciJlGDACKuFXL7rONFtOGXEwVNgEjSbduz9WB2ReyCx
 CYeh6s7xNUorvwBkCcpAW1V75PYPSvyxetZrbH6f4wj3iqAhUQYuJLnAfMcFZ1te3SDui7ryPgI
 E0dV8SNLUHqkTaqMC+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180035

On 12/18/26 10:02 AM, Paul Louvel wrote:
> The XOADC reference regulator stays enabled for the device lifetime and
> the driver never uses its handle after probe. Use the devm helper to get
> and enable the supply, which also removes the manual disable from the
> probe error path and remove callback.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> ---

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
