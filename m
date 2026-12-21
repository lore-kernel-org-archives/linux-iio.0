Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797846153;
	b=gr6x3p1QyLHvFCQLJNLQLj3gphRp05eEUNat9x/lQe2K8DVBKW3b2n8esRCyIUYEBL9b
	 89qNPwXhMw4s6klQCyILmgEggmS3Mij+pBgIRpYwXT12aa8vGK1ioTYWiPa4c+Ccs8Eju
	 WjVg05Tssu4J2L+CtLpXCPnUuT7PaxX3pmSfE5/OZs7qiZX2M8uD5KQAsiwtcebNqbPTr
	 6/ACzO4Z/7TDy2yYho/YZCMAUD0uMe3lsJooqWkxfPHwL5TVxAEOI5FMLYNikcy0dcG8+
	 Hg4YxOLuyYXQreFECrc4pjfrjg83W/rQ/k0HZdK9IeWi5Y636rY33LPUTOGrAeDb2qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tvy3r2CboJnRuh458F5N4gt90ZpH+r3j+uNU+ucEEdY=;
	b=gFH9SrURhpw6nO4iWSYsVVoNJnB2x/IvNRr7zs5B4Y978951K2ak4FRzPWZquLUp/bHd
	 pybp8//8qPKLp+EJqkMx/f7jUDjxbF5mZvM0guuONft2RHNrzORdolSfomw8OeEYiavbb
	 NGCupiAcBeEKkCChhG3+i4T3+Ek906KZ+XzWqMoi/TQoPfYqPlxDjMFr5itDCM3pM1MmF
	 DACHgPewxPBTXf1QwEPB3pe/bSDftcAGFq/qUxuhBRxt/TY9BJEtgPqSwNy5MhLyUz/Lq
	 g9+vT3Ulub9KRFl+uqc3DcKdv/mARE/c9sP4AQD6dbm/iytPRGB7qkUCfryV6iqqHNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSsu+lFw;
	arc=fail smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37868606A334
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37868606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSsu+lFw
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f19d45cf4so42930691cf.0
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:42:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797846152; cv=none;
        d=google.com; s=arc-20260327;
        b=HLKZvJZwPJHTydKoe0kqW6lbNTXJTFyliYAaz2KZWngYr00IkQxDe3gakdt2dSFCdG
         x2TFS/CawFT36U3xA7Q5ZBUlXfDDslYFQwlRstDrNpyJh0wn2z25cktDANP6xdgzVTlP
         u/Q3rl2kzGzDS4XmBMAU1Nib/66lfckUqBXxh2bHSyadNfKC9I4mbCGcMXLsaWjaEds6
         1DhVqQ4gLBGpJbDw/LlC/+mg5TmLhWIC83OzjLWnnuXBtZo4164dyWu+IdqNx2p7+xIB
         z0abtd7FVoq+bFCIeOML7LQCrIbFxyMT5SD9E736nCxu6c6it4ZHs59EU0EbEVLCl21n
         k0Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tvy3r2CboJnRuh458F5N4gt90ZpH+r3j+uNU+ucEEdY=;
        fh=XMex5Hp9z8WEjx2vcAxqSzmLVk1Ecmiz8E1WU8QjPXM=;
        b=maz571CMXLcTLvWMf6O6Q5BxznswyLuN1cHHV824IqMqDfwLzm6awcBe8cmztu5SxV
         aLwz0P6QP4vIyTYBqXIreKuRZCMV1f9629DnvSbmZK9MQfqmCX6g3AyHo7qUBB5crlmD
         Dcm9CnaLhJ7KYg9XxveTqCwQXxCTk+GqfAf9HBzx2sOFrpDfbvLNz7Tkie4AvqyVU+1s
         ZL23a4vOFZzNhMnyCt8m2Y/mH8qlIWPNjWgXp13UOPDRz2mmpF/q1CYK8w2x16Kmx2CM
         zkU8IUTB9IYqfU3khtyt9U50zmwC2dU4GCTRkMQS3pu4TjUnkBmM+fTP++EnFuVTYmD3
         JE0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846152; x=1798450952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvy3r2CboJnRuh458F5N4gt90ZpH+r3j+uNU+ucEEdY=;
        b=nSsu+lFw3lQT4pFWTUsiIuQYs8rNGV7PBl0ygIl+Ryy0uY1GiP4tjB4MlP/iMtryjT
         lA6F6y/fIg4I6ZBHMrF+XL1tbgNQDRmaHX71lv27bwT+KmQ39bXl6UGVtDyU5G+hHkGt
         73mGoI12e24h/uTSympm4c1SHL6jyojVtZdvt4yCHhEvnfEiRFQQQTJWVu29ys1HRY1Y
         2zBotCyXjP7q0k535yFY7Jlq74spjzGFKJ1GvBIiDW0amRLYdjenI5tgs220bGs/5zQW
         9u0qNesJFcxCAqUsNqPACF5SnJdfuPtQdpFIsbZaCu58s+/+2bkdQLZAtiU2WcQQqH/N
         EZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846152; x=1798450952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tvy3r2CboJnRuh458F5N4gt90ZpH+r3j+uNU+ucEEdY=;
        b=rQRkjtJTDqkNja/1rQ5TUI55/IA9Hr2D4rEmzbCBXnwOckhl6pnjA3yXyj9vBuSgKg
         Vl0CC/Yj/POGBCGynhpbpyTjEWPLUMZDuZiGuCKh6eDFG457fukbDk9O1m4pJnEghQ9U
         L2JI50JoP4KFL5A5OVdgVd0aTlGf1ktdqy7QtXJspT258SKJAVWQUVx5AaCZjaLxjYnS
         vdh2UibiIl8y1G+yd6iBtVhjQfojomnPGSOWUrsPqW1Svp06hSB2IENdhYB2hay+cZ7H
         o08jj4wPxP6QXi9QZVynbVkS7rPH6ftDsz0OMdH0BjEdutxANmtEqbSDyGknUnnihXZq
         Og7Q==
X-Forwarded-Encrypted: i=1; AL+hErH9GVAcoXaNeQEchuIMEmHOpKexbGx9eYY+pSy90oZQAMtU4a6fYh05eST2kmoFVEi16VO/Y3BKYtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwoF3Q6OyNLLVFbF4EpllUXWf9t4FR6KpLx1W2m0xYnA+ahcvX
	4S3jKbFODbUGYFswtYbUL2TMtgs2SHAAksePLHL9fY/GYKnedmaF2zMsh4Fdpqb2ulzmI4TjGkL
	gwFXswC2sFM7IMd/U0JvBi0J2EUaJhag=
X-Gm-Gg: AZFdTZduhyk88LqsdHbKqm+7jMDEQP+gryWy8XAG9ecLYiouhS1rjus4rjznmgbtgM9
	x+TOeDppAa9gD+CSPekoHvHM3CrMlNSAgzgcdeev2fo/OZfM4Zh27BoaBMEb7PbHLYIzJaAL3H2
	BF7sgpYp3Ub4fP8k+JoeS/3VB5bHyFGta0iehC581yOkF+QSV5P+H0qKsih9qZQw+d5HZy8H7t0
	EidQsLJdq3qt0/Bb+Q7SV1elBG+XuTj4ag1QfIgswhg2xxBqTuKW7KftY/1DfHjJiw3r+ajuLEX
	3NQhqfVbjSbU2x3kb1klMb1S7xdFi4RDqgTmtM4IVApRDZvRm6/WUpuls6WrQS1lbTOha0WsTHp
	1REqu0jM0GT3V3vgYr24FSiYunLAMLzQqukBDmIRfPs6k0cC1Bge0kAiNAKXIL8cwrxudEraP/5
	yKf0EMEd1kK7nIo9y9OH7QElX1DNP7AEHixe8EwKG9FigMo8cztNr4eOx8+MOEy8eBcubB0paP
X-Received: by 2002:ac8:5f4d:0:b0:55e:ada2:c89d with SMTP id
 d75a77b69052e-5606a506b23mr119860451cf.12.1797846152205; Mon, 21 Dec 2026
 01:42:32 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213041557.180-1-carsonwhite060@gmail.com> <ax6uZraueIzpExQS@ashevche-desk.local>
In-Reply-To: <ax6uZraueIzpExQS@ashevche-desk.local>
From: Carson White <carsonwhite060@gmail.com>
Date: Mon, 21 Dec 2026 18:42:14 +0900
X-Gm-Features: Aa3M54pl9MPY7GRXRmvIdTfD-dSI_YpXsFqwDRyPl3yV_M1Gy9Lb_RucMBaVdq8
Message-ID: <CAMrKeeHTPJ742-o+Toz807QK7R6NrNhaQES5rz2oOVpSdtTDHw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

On Sun, 13 Dec 2026 16:40:38 +0200, Andy Shevchenko wrote:
> Why do you united these two? I think they make sense to be separated (in order
> of better maintenance and readability).

I combined the cases to keep the sign correction in one place.
The fix only takes two lines per case, so I've kept MICRO and NANO
separate in my local revision.

Thanks for weighing in on the separate discussion. I agree that
(1, -500000) is invalid. I've dropped the -EINVAL check and its
tests from this series so we can settle how to handle invalid
inputs separately. The offset tests cover -1.5 and -0.5 in both
formats.

I missed the cover letter in v4. I've added one explaining the split
between the fix and the tests and what changed since v4. I'll wait
for the discussion to settle and leave at least 24 hours after the
last reply before reposting.

Thanks,
Carson White
