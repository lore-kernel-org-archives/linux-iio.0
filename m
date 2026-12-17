Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483219;
	b=b8g0iP3KIcekj/rRaX3JHBefjob0p8GvtghjnUaYpRCXG67nIS0sUCItIU2105ESan8h
	 k6S0rLo85WFPCB+vMEaRdFrswBFmF778+dYf9kUgUqbr34exO07mdS0yLaNzt0qUWjz4Q
	 iiDn8N3bR+9yQHn1RQVNiYTYHmQiRr7Aus/r+pTjgf6SAkAYXmMhsSMTnJQG+rV3jNjEf
	 ptSexYsoN6rx1wAHEnqOQOWOWnRqyJrlBv+3LvNCooRPSflGwyXAzAPZAWcH/IOgz/S2s
	 tZApqM0giJ5bhmS7pAERJLZLxfHE4inN/P90j7OdOxTyDVT+06OEOZCQU3/a+stMp6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
	b=PBcx7P3lIkhTB2cD5eSN/XxLR5YkKwSPPnpSLKNcqElzHTLbcRTMV+hgN+uvPOBeBeXa
	 EZgjxMrrtTFsh+wkGWqkEMqlfd/WVU3u0TrBCVw86x693d+ofn62LmzgqFzkJGZwpBFXQ
	 OMHlZW0mYkUfl5exMMhltvI/A3zBwFnoB6Syv9eOnIuvxJX56r/pdwGjol6IHBgZlLvRQ
	 AX1Dje/rt9jMQQqKJ2EwX0B7jtHHKmMYD25+yYF0u5oy58M3IlVGswepDg1j0FLi0Tn0T
	 sxKF2DWhNOSJnfpXjQcL4Jlr/hMTV5t7+UyUNfcr5AL58GJmLS6BYYAO2iZDRNoGwZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGFs6Rp0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6975D606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6975D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGFs6Rp0
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db0791748so290355d50.1
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 20:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483218; cv=none;
        d=google.com; s=arc-20260327;
        b=jSc/MTckuUebpzeZuaayTTOF2HzgTml6Tu66pDT/B8U9xE5SV2p90ths1IkuEO6S4w
         EMKXasbGSoD2Xvf3UhsusEafkawlbz67E/SIIi0ihFyFo9tpR/xI7QPFxxOqarPRFu7C
         yqNcTyv/YFrJTgoNCMxOS5/rtWoeqse28l92cHa/7WnHU4WLHgIAHTQWFPzwO9bYEtWl
         nB1ZIz+/dEDz6IF1/Bhi5FJdgsYQnMw2KfcOLhyJXsiaeHcE8H8RDVcVbwQidZ7wdHfR
         wJjMxR8UegO1PuzyBP/7bVfSB7iZWYmTs3z3NXa3hCnbKOz8ti4rU5VHgS5mLaSFahCx
         Sbqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        fh=Clx7R2x8xHK/DRgFt5We+VXP9Gh7UmZuo3ttK+jP4TA=;
        b=Q04pHxaIxdyFDj/Ul64sPT9Yq9LP9bbtm0Gt1B+pxs86TfpdCOohlXUQjEGlwnv/fK
         GCE7X93Ge+4J/mFoIc1miABd5aB0GBzPiYnvddvm6jShA7TEVS6x+35+1OO97Z76I2CB
         iXbybahMUfDOyuxVZqQCcv1sAMJoBJ4nCU9XObkfgd3xF997lkvhLJhllyrctZMb9lAO
         RFWiDrRo/LD5QYR51KCALgNgPZczsMsmVFPXq5r4f7NM2EMgs1X+lu2dCkURqzQqKHtz
         X4NA2jECLlEBU5COJr9v5b9jv5nit21XCzDjedNAxfPZJZH3R6N2zqRejZkD5kZ1SduZ
         IN3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483218; x=1798088018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        b=dGFs6Rp04YhPtqZGaApNfKI/1CMGLe/70LvchTprqnP+dnqBVjAZ2zsfwf/kqKvJx6
         +CwMFUJhcOLdB9aFoGxT+o0wgkVyR+ArgW/YUMOId8vlDKGk/TDLIsPf/xMZTiXLnsZM
         0FxeHBjuVI0Pm7alPisIWqOTrSWk8rtehkCw9EAEzaXEUiRQE9SOYrbJy9yBeGebnldz
         pmKVnuKohjmo2iAdpSOZ1/8CJ66t2ZctBwI3zU90YVvcKsN0to7H0xC6KyiorDqPmrnx
         wQ/zV3eqX0s8oQZuxIozhYkgcgD5pJojPoB9Ak0TfyRbAFwxN9ZRzA/N18YCxKL9z3aU
         uDFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483218; x=1798088018;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0R68FUUpteJ94XFwA6sy67D94+gllOAIaUOo1zeiG1o=;
        b=WRAz/278yUUXrQbWkYgeQwpgHWy7Y9aiCpK7t0FsyUZGWRRaNavGVBRAG6R6YMPSJV
         yzCaFxL2QVR8SNI4ptwh/6Ko3TdQ6iGmeWeDz9ozDmUJZENZd5TtmkHNraSpRwRnpLjo
         DDaGPhJLIk+tUdkrvS2KyhrPwaBHLA1Iycap5Q2gy2P8OCBXOdBEI1FPehf8GfXUNjCO
         C0LDPTaEyqqrDD+hoypQspEeZSzXiB4MFbjxRemTe/FOg3UB5sGfwWtLI1o+Mi16kUa7
         USHcl9JRW64CxtYG2A3tQYdwG093NSccXxFfX1FhU+1SotAjVFIGMo0dMMvBdXloNDo/
         oT7g==
X-Forwarded-Encrypted: i=1; AL+hErHoX6dPAv8uC/ttTpxxmwIqRoXXWSmMCRypms3MvUJFQqrSqSPCqdqg2inmeADYCHBf6LzjsXUjko4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpOTU1CFNRbYTOKhQWi9rmiTtQzBAoPF19lFvwfmOyawfyDpkt
	iXEOyk7MFea/gSXE0IoNRt94k9+h5B35UGL4UKfSO6Q2mBUScSd2DEYrg95jg5Zcyti1oKaeLzq
	1/kyIEEeZLGP95TYNIigU9DUB6HQalJg=
X-Gm-Gg: AZFdTZfXd+iwLxvz8bfICWTBlo1tvf90jT9TTdSzfyMEEzs/fqV42/NDnLCxWNFGwzp
	17CDEeEeMDeVk9trz2/Y/VmwF6YCjQ3y0dyFBXS2mlMiPKeGM6W1VmCs5oxbhotuT1VDLYHneUr
	IYfHtUtsgIWnnwtpyBKmLsgc3rRfH1N9OT+ST//XtVuJSQApbXt1pc9DS1q2sK/4p+HdF3Uf6fs
	uqC6YMmBIpYpN39geQ6JRteHLtgiKKlXp77t/DFgaEwqayaKrCirjfZk7VdXivEW6VI+z5+G8/J
	38jtRRSbJx5BIRrLyevTCNIITE8ytvJuhPG/HDLeh60FM9+fFNoHxCVovmhR1Nze0fCo+CZQJw8
	pT/eTjuQxM9LvvODyrHCUGrqwY2gpcY/Hb1F/ZLkbeHgApIIjEI3IwLV/t4XEWwv3DStmn5/MX8
	uOFM3A9ZOdl68I2nfPEGhzcJ/TReCz7zDYZ3fbWTYupL70MFnI
X-Received: by 2002:a05:690e:1904:b0:680:68b7:30be with SMTP id
 956f58d0204a3-680bd5d5f12mr245700d50.64.1797483218414; Wed, 16 Dec 2026
 20:53:38 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-6-punnaysharma805@gmail.com> <ayA3XOU4KexMSvyX@ashevche-desk.local>
In-Reply-To: <ayA3XOU4KexMSvyX@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:23:26 +0530
X-Gm-Features: Aa3M54p-kV0jivX4PBA4K3QQljC-ix00xr-IyuYrUCmprVLFaEX_jA9pMqixmiM
Message-ID: <CANw-i3nQZwQSbxu=T+0rZL=dMyg0Mod5R1TuWN70gif8WHq4kA@mail.gmail.com>
Subject: Re: [PATCH v4 5/8] staging: iio: impedance-analyzer: ad5933: drop
 casts in clamp() calls
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:37:16PM +0200, Andy Shevchenko wrote:
> >   case AD5933_OUT_SETTLING_CYCLES:
> > - val = clamp(val, (u16)0, (u16)0x7FC);
>
> Have you read yourself my replies to the previous round or you asked AI to
> summarize and miss?
>
> I pointed out to the inconsistency that this one should also be decimal.

Tbh Yes, LLM moved this one to the last patch, and v4 was kinda
rushed too :-( So yeah, my bad, v5 will use 2044 right here.

Thank you for your time on the reviews, I really mean it :-)

Hopefully v5 will be the final one.
