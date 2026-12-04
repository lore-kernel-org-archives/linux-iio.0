Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381993;
	b=YR+blu+QJLsFEurGaGqxf3jbkNPAuS+mo0+cN68xmvGW3cnTpRpbiXfnOcWdyrT4Jq8l
	 EcA5cdVCO+3kAwCsejbs43quXrT5UvDrDLK3eAB4cvNsqZA7CfJJEDp9pBEL1oRRpeWv5
	 s3Xy5jKGkHbwQcznO4H/jMlKz4dQWJWz9BBptxdWy/PvPu/hkGxWiHhTYrTq7tQCkJQem
	 4CQOAhySHCMwECck1Ke68BCTB8Op/hePZxvp0aDbhHSGThfSV5z3mVhDR1LHRoZW964aM
	 AB7PyGTkZaTJjQN+8znQPC6e8vNtcuhUF1AztmCKulC2rJBCnvRdfAmt6oDCw8i8fVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381993;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=KLV/rYdNBjxyIB5AVqyWOo7lUDCMMa9Q/bRyud3W7No=;
	b=rv1OhdVVp+ETWKjA2N8eHJj4NbJcPhSmOzaQ3OeCmp/RTrkTKT81ZJVampc3HCrzEawJ
	 aN9hkot6MKiIiiuPL2yFKu7NW2ihyRY2qdLNo8EQ+96MxARb4cZEjyCc+M++ddu0pU/xW
	 2G7qMUElDvS+XCVIpYLn/joBYK33eRGlmFHcO8k1SxXMJKYF9RY8gWcQdATHRqAD5BBtZ
	 yIzBxxunMaFpa42Pjo8yLbJzjdm84tcpDJ+V2NgtCzs9hn0enDUcPhmBtFngLymdmZVF6
	 6I3SY4slClCgRUVhajkAizgOnuNC6v0aRmuRMrnqKEeuvZ5Lf0+8EH69UjwzqSHPalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UHxO1c8W;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5C5606A32C;
	Fri,  4 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5C5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UHxO1c8W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796381986; bh=KLV/rYdNBjxyIB5AVqyWOo7lUDCMMa9Q/bRyud3W7No=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHxO1c8WJDn716Wo+vtoEuYLdq2C+Mlvv+M/3+FHE0zJ3sryVir2N8gwJimWjoTWU
	 SCrnMNHquXpKj/Q6tnizaZyZIQIKTSDvO0xDYsTy6ah5ygXcRKcZ3ZP5tSDiBlTkSw
	 Ki9ayu+MNSHpMetjWTDFsj8NCkLo2j8WlaGh+Zpg=
Received: from [192.168.123.32] ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EEC0ACE3; Fri, 04 Dec 2026 18:59:44 +0800
X-QQ-mid: xmsmtpt1796381984txrdvi3vc
Message-ID: <tencent_9E503F1509C0A130896877C0632545742305@qq.com>
X-QQ-XMAILINFO: OR5rDBBXAGpMOzj1R1fQf8BW667M08REjfJdMbhyS/QIg+jbV9TgURvGBLtOIp
	 fOVdxplHQe7iT4eUwrJ1S3MC9tDBatceSSsQqERkmQ8vFHQTNsR9We4l9WVIoBi9bsaCYWW/K1tz
	 +DjBpa9nvkHAriG7Ux/IfjGt7cv35V2ZGir2q7xZU2iAsefwHwdwVm5W8DFOkoFQakrUPnudFcVQ
	 CvCoLhOgGnZ6FvywJCQRXlyvGQmU9vR+l1WLYA6Z8yxpnyiheFoLcn5YLv/DEZof6kYfdWveeRpy
	 JCd8v+QNnJVM1f7X0pPPIurNCyUq6SfQRnzyk8Cs51V7Mb39w4FS0Log792PLcAA2iAGn+layyrL
	 Z3gjbxQF105mKiv0qx6ZU0B81lCfTvUSFz9v8+fowlq87286eNbwAktCf5+7B5CKSl/czxfD+Ck5
	 KzsDiWx+KeJgPhiFdLiwzLyxcih1ZFssOxJ0zh4Z936Df39S2W5qoLYZKKpSFm93BMS2IrNvgROb
	 JRmSgLmp2CP82EEnI+deuPnhsFF1xtNSUCNSY4sDQSZCjXOcJFtbjbK7NmHFl12Dzju7/gRQmVRC
	 2Vfz3bSh4THvzMx1oc+nHOYre4i24zVKVARTNIdMdhi6ngVyyNiilmrdBw+MG/sHX0Ragd7woe4R
	 Xvob69sszM3zPfwWx8meH7Ik3Z23WlIMRotISSBcpdaoOqfmpci/RiDcdGiAdlIfJkAGGBeuS0dM
	 EBpyXFbjryJVvYm3VscazW1yNftvEKg/z/yIyVuCfQ0hoMPCvqBxdB6+BPDGNimIQ7GYcNn91xDy
	 0cwujmCTnVYoU7k0r13CnIRF1jz6JzcCvhRbG1UhTjXvrZYgpLk+/ujXd37Hxh3Xm24wzPshpxEp
	 7X43oQCShBbNJfP8CY6JG5vT0KikNPZwQYoxZhJcyWC5ZunGefAiXRNo+OcybtgsZ5klrK0eEcfv
	 4Drx4faJpUeHoZH5yGlwM52ioXWf6UfTFVWCzD0nYN8Z/0l0qWf+4C+91ABcmwLRua6yIvIExjla
	 wgmz200j/+V420S6OXDMZ5zsuWJt7NKx6mf9daf1GsL1heuPEotsaXxFMjN3pUjd8fPOFx9ZI1u7
	 Ad9re/3cFPJY9MDAWPhYZWJEv7QL214YipkY1p
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: NanamiKite <nanami@yosoro.hk>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 0/2] iio: imu: Add support for QST QMI8658C
Date: Fri, 04 Dec 2026 18:59:09 +0800
X-OQ-MSGID: <179638194945.238221.9770820558514952176@yosoro.hk>
In-Reply-To: <axKMTowm7Jz04XbA@ashevche-desk.local>
References: <tencent_B56B88B0062C57D844D703DB526F00460A09@qq.com>
 <axKMTowm7Jz04XbA@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Fri, 04 Dec 2026 11:47:58 +0200, Andy Shevchenko wrote:
> First of all, please setup the email and patch sending on your side.
> The three patches were sent as three different emails! No, we want
> a single email thread (for example, --thread to `git format-patch` makes
> this happen).

Sorry about the broken threading. I did pass --thread, but smtp.qq.com
silently rewrites outgoing Message-ID headers, breaking the In-Reply-To
links between patches. I'll switch to b4's web relay before sending v2.

> Why a brand new driver? You should research existing ones and if there are =
some
> close enough explain, why they are not suitable to host this HW.

I checked the existing drivers under drivers/iio/imu/ (Bosch bmi*/smi*/bno055,
InvenSense inv_icm*/inv_mpu6050, ST st_lsm*, ADI adis*, NXP fxos8700,
Kionix kmx61) as well as the existing QST magnetometer drivers (qmc5883l,
qmc6308). The QMI8658C uses the QST/FIS2108 register layout (WHO_AM_I at
0x00 =3D 0x05, CTRL1..CTRL9 at 0x02..0x0a, contiguous output data at
0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
tables), which doesn't match any existing driver in the tree.

As for the use case, the QMI8658C is common on low-cost embedded and
wearable hardware, and I'm also using it externally for orientation
sensing on my 2-in-1 tablet keyboard cover.

I'll include this rationale in the cover letter and commit message for v2.

Thanks,
NanamiKite

