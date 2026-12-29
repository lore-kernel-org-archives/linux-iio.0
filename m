Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798557853;
	b=Hmhu0298Pjm51GyjufF+ZPJiKCZTGiXbXEjc36MqJApXoiPuHfLilB10ozYrfM5IGera
	 jNDDOQnxQNpwsX2P/JrDzPLzBZJDIP727ZQYLQY11HrLMggAudRY7RFPL6glpQWK1joAr
	 qWpa1vEao5VrUpXZ9rnyosA3Yhb/i7+ZFMj1qQhAZwMveN3aFKi+ENkHv2AYJkxo0NbRM
	 eYcCUJM6dZ0LqKGOyChFd7yY+bcQVH8gPxDfgDGkH1FEcwY+Us3HBNYioqMZiVGXoqBUc
	 62ZqJ9J9TrLzlbItSrO9fKgCe37L/kFj1u4rdA2rRTLJHIlFBcYZEsDrdryTzgL80QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eVp7FOk83pQuHf8D7Iq/btMrmRZ/1TuZhEUayL6xQGM=;
	b=sIvXgoBn9HKBUv8MK+RmIzFNPHpjMhW/EmkRUl5I0pc9CY9B23vJHJ5i1IN7PXMQTeO9
	 DDpq+qdymKz5/TIeP+av8WhYl+bs7hQJXV2LxPt3WvH4ngWJVdRd10cRxRfgxZYL1MfnA
	 qPxCjqTPjH3WCpCQvQ2HW/nBnc3EQfBOILSUYyvWRAcEgzovvUXtmrsuSW/CUdYQGVzsJ
	 DHa4Fq6i53OeTQzDQOS0RsoD+RndcdBdrkXWYzHyOxZykCaHD8wb+qwtCHgsjKlDRtQHE
	 p9C7eHQzG0vxJGty2vjux4VYRiQv0gfWWVUXxYbm7xbziX0e+tw9U8wS+mZ8mYz2+ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sf8Sfsrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76011606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 15:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76011606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sf8Sfsrf
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so6672238a12.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 07:24:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798557852; cv=none;
        d=google.com; s=arc-20260327;
        b=LlQxj2qLS0e8k3SBfg4vVAyXdky9OhhR15tE/P5OkqvBOyXQDY4NqctGllK6yFTj1U
         5bzg5a5guezxXwfQg4/BUrCjqwdF/QmVDrWldAv22mS43Vr14RniWWWlEwtcZKKe53g1
         S7GHBhy59wi7zirmNCCq55GeyhCc+6drhkADhlsKe7HC2UAKb18LdN8QcqS59DNZDYoz
         xZ2DNBrodAWltIU6r8oeJmmDOwMk0yCPIPrYZfpdd2/DVgktB+oG3SgdMhNcJWm0/Mfp
         fmp/NtuwU8rt8RgjqOZ+NpTlESsTLrwwgrFvZzbXa+tVLtvrDnYOPRDlWD1E5n8Q0F1W
         joUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eVp7FOk83pQuHf8D7Iq/btMrmRZ/1TuZhEUayL6xQGM=;
        fh=v+0i1vNGwQLib92x2G68BufSvKXbc+FdFSn+gkH09VE=;
        b=C3YQOixnNVpcTAUEAsMwH0QVJOrEFqISq7ThCz43t60F1X1qJVgg5kGrcbMe3ZqQcB
         duON+p5IZh1W6jdmUHnoTySGGM7vfrlfsA2+CE9Vs6W4aSeX84/m+ZQiZQ0dhjMm66Y5
         zziMSSU5ks0ykqsMxwFxILTykNOdLxbcEDkZ2DdnLQqr6lRZ6BvTRbRT5PTL2IPq1nS5
         292x3VScFT3roXbm2t9/656yZfSuR3hj/hzj1dEOWPn6xVCCgt+22dF+HpAHSMoRWPFq
         CrkUUEe9jDQALRpp3QO/nnbw6sWCgXBBKHAWMT53Gy6PYhojbYeBU+xfwGVMW7n6V6f8
         QPuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557852; x=1799162652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVp7FOk83pQuHf8D7Iq/btMrmRZ/1TuZhEUayL6xQGM=;
        b=Sf8Sfsrfu6eYNfrEwGawYeGklmZira155dErk8PdJlRJcfOD+Vffzhtsrz24/cIe4X
         C0b4Xlv+DH2aL1nU84s4q9y4uOOfBh5gQlXN9ukrMBEFCU559JjhQs7w672KrKDt7Ssm
         sZuQUhAbXTpUb91FP570XxlAdvHzgXNf0dz36BU7Qxyet+p9qUuYWOkppWNXW8KkmVaF
         3+y4NPZMipP8ag3Cvd8aAvOiH3NOPOE1eZuFj/sm6ZikGa81oGxH/r36u+9LwxsZ/dFx
         6zEs41TK0WOUZpZtjjsb40z5V90U+WTXfxLpDAmRC0Mwcw4ZifrAJyVYtq6FOTNv1p9i
         WOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557852; x=1799162652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eVp7FOk83pQuHf8D7Iq/btMrmRZ/1TuZhEUayL6xQGM=;
        b=yR1AsS5CVyAytXiFYlCXAUZKTRBFtuAqKh+WSt4f9/2q7ZOY91MHShTfbefnpsmVdx
         811ISCL7FYqSwAtRc8RnuRaYJCchBk9eIKGMHIIEYYrpbXgtiXeXvqk7hXtPO2x5xmyA
         Z82s3c6y+z3Q/F2eI+qO6QAMB03oE1tHD2HBf0gPjflnisDMmcyZ760gDsNqZWtdkYB6
         sZukSuGigilhavg0mA5l8MSCRcF6y4vFWXepAU2iolCQx8gA0rj59/aI4oNRiCarCy8U
         2BpBiUjxIokaWGwmgZy8IEljHHe/JSSB0F4WH+gz69+0K3SLj9OzW3UdP+Fjk3g7a8BC
         wfEg==
X-Forwarded-Encrypted: i=1; AL+hErGeVdOymBIfbtCdDrmpO7A//mpOlDPU0pdzlRQBlG+zwAm7MgLt8kbw9eV8bapcc/42uflTvWDOcc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkpMyZhEoFJ5jUgXmv4myfqIkHiTyHsCaq1auFCbAPRoFb7NhP
	6NJHk5Jr+IQELIsDEOBqLSq6zVATngE79ICP0J7ZrqTNcmUnkbrluEJoKZ1qBWBvWudfLhDXIG1
	yaQPbRdVtJJX/1WYDR8dJ0auC4LROv0UrEv8fJBDAQ+YA
X-Gm-Gg: AZFdTZclRMoJDTgtjftkQUvmAmDKnjK0mIwle4wj8FsXUGznqAMFSvWL/wW63VxrEso
	fYr0gR2dLDV1gCRFaTUPXs2xdUBqvxf5Q/PEUi0+0WDt9AAHBbBoFLxUtawDoM3ihBtTBrLayvK
	9AS21KMkH94SIXATOMb/VxrM/XVrxp7ZJ689TIN49xt682UDpCvlLKkPbauPjZZSt6GYBT9gM7T
	pDQ5ZwfCpZ5Oww046O2IV2zfboUOCPMMBFDSa09qqC0rIr1On8gcOK5AEqTrrp6J97d9o6ezLdl
	0oSuYlVz1aqvFIzcYoDlZgDtOCyBWrFAkEnMmMF0ZFv8cpa3k/Qy8hyFOCZ8HO0x2txPgQ9X1qZ
	py7K5PC5U+slOGDbJNB30uwT0i6VFF38/kKwR5umZ9vbqfVgK/RlCl2OsQLwQr6fj31AgIEpdI9
	whLkNFwnZGxwRjRNNC7IRcnQSKFnb01Tpc9BgsHV298IRvBjxNUvxezf4o+Y2haI2+hcA7Xco=
X-Received: by 2002:a05:6402:5110:b0:6d2:980:e661 with SMTP id
 4fb4d7f45d1cf-6d2fcc614fdmr12464792a12.6.1798557851628; Tue, 29 Dec 2026
 07:24:11 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229131918.9132-1-istiaqmahbub84@gmail.com> <azPCJu_f78-SO4wd@ashevche-desk.local>
In-Reply-To: <azPCJu_f78-SO4wd@ashevche-desk.local>
From: "Md. Istiaq Mahbub" <istiaqmahbub84@gmail.com>
Date: Tue, 29 Dec 2026 16:23:34 +0100
X-Gm-Features: Aa3M54oLvZAj5hHsNpmpee8ZJq1AQ6nUA_BlxwLrimJSgr2nSGuSw6pL0DkFVQo
Message-ID: <CAD2TYpQKKEqVSa1=SsR39nvAJcK9xY80o69urfvEKATcLe+tFA@mail.gmail.com>
Subject: Re: [PATCH v2] iio: accel: adxl345: Clamp the inactivity period to
 255 seconds
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	dlechner@baylibre.com, andy@kernel.org, l.rubusch@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

> Also consider to replace (in the followup) the call
> adxl345_set_inact_time(..., 0, 0) with adxl345_set_default_time()
> in adxl345_set_odr().

Thanks for the suggestion. I'll look into calling
adxl345_set_default_time() directly in adxl345_set_odr() and send
that cleanup as a separate patch.

Best regards,
Md. Istiaq
