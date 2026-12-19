Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797672476;
	b=MxCbiGO0Bcbid0Y1axXbhJOUFXuhBgcJd5cSeAZop6VEYNo4vbjb/aCH/SOhVrkPmdfk
	 /ir/sdaRzZk9lU4QhwFMRQlDGtNvpGUMxSF8IzGxaH+5rAmGw/MW3sxYHCIRHP4ogwsPf
	 9tZkXn7oTsk5OYcBnGa33z+FT0RoSowctewx2dRX8BoAp7pyFOoWEKsvwJzOBTlpNpkc6
	 k5k+7IjsUVwdG0OzxVHP42nae/tAa4gyxBShm/d70+yqjWlhhaw5vFViSPB40LYnwyeGM
	 CIgiyeXYEveM2DZNXD+0xSzn0lTZ0Joe3aUm8tz7eSYg38ntti4XiWm+7yvHVvs3HtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aoVem8uafeZxbmLZzZrwSRrPWsMXT62Fl7d5FzhDrxI=;
	b=2pgS8JBKwaO8OfDWP20HF24RNSvzGlBuTjnYZU2DhO10Xv8RvTe7jSNwXQUyE5sDyXm6
	 R1gntu8UODMe6RKwv51uAdfeC9IUVDoi1rRWBYCdBigPUfsUCP8du+yZxc9SLISUjw1sG
	 e/GxHSRj+lqpkHt5FOnuT9n7Y3MOTArggilpSf/IhsTS4zqyoOu4nDK6QPNAJB5Lfn2KB
	 nhg1y2znfvrwLZVDvIeOVP9zYDkU7MUJtsIMna3AqIEOGwkZ942nlkN7QoUwaPSW+Kp9A
	 jn3L72ULya3tyfi7cHv4vIRwptzg+suOhULTEzIeDVPnimBAQnQqszbK95++v+fWz0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf7XfCVR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF0C606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF0C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf7XfCVR
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921df8ee95bso25281396d6.3
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 01:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797672475; cv=none;
        d=google.com; s=arc-20260327;
        b=KTbNMWm2njG/huaz7zkT2vuD2iz3iXysOcLD1cUpioam7N9E/3FpnCQodNryIsZidM
         LZIVqHsyL9BFkccl6tib9FVtuooc/+UGapfDoLIZyUka3dfvLDR2ruJwLP+7Z/Ddec7D
         GUv8lWLBvOwpCaAkM5t5bZ+S6j8xEwGKIjzlhPCSCCUqC1S6NNyd9JVpVSl/Kb1xYUdH
         k5jxVxp8uOpaXtbvGd69kB6wTe1bOOQnIDWnm9aQWxDtv+2zYnTF5mV1Teaif5qGs8Pw
         PM5OCUHFMNMWN7aH9nt9hCtmgs80INFn8SgGT+hV9d5SqXVcbB9tMQC+bv45ccD70CwE
         QmMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aoVem8uafeZxbmLZzZrwSRrPWsMXT62Fl7d5FzhDrxI=;
        fh=zmSfFvfQ+7aUW7khog9Q2uQA53WOiwlnYmbRTS0P2mo=;
        b=RyGkFPN0cSSdBE+F1JSkihK7+LjGvCryGxX9LvmKpkTp6o9N/rNx0IpNBDzHrjBuon
         gufu9ilt3h13kXV+in7Ty8QxQx2RoJr8LR07oIIlqiR3wuKIw9I1nKsOKlXh+PMmuDaU
         OIHgOmqyzL0sIRY1dHLu7uJD8g+RZWVBA3udzJCNv6/C1EC74vLNEy7uO5y8OL1NBqrf
         XHmLD+L4ThtQ+iuvKB4vgxxFslDUXRasrfBBVQaMBAJ5dAyuZ5I/7atOKT7Yc2SJOuJC
         aqwinRJv4OOpKrkd7U9gp8k3uf7xbkHgeflSHchB553EttMo5cgCpoxkxkWejr5DGXN0
         firw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672475; x=1798277275; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoVem8uafeZxbmLZzZrwSRrPWsMXT62Fl7d5FzhDrxI=;
        b=Vf7XfCVR3nfDQD8goDEmvDity9l390XCPFA+ef7e7iBJ8Q93ehsyXRDY5VWG10eUUM
         uZkz9qA1u1Q4Nv1Erm3+kSIyh2Onduz5aC3MlkpBg6oaSj4jHvNF2o9d4PWGbQ/vvfg9
         orMiuJ+sRRMJ43lJ5XFxTTXSWGkLuGFdqk+g/TVE0gyzAUcXTSZrkNOQf70t/+UxPA6x
         OyMoGHXMmNOn48LINzOEfm6Hsc+kc/rDpQLMCxkoJDEXxjiL5ziutex/7HKOAkPGrWDE
         GZrwgo8e0NasNJjMT49pa1OMAmcI5exOeaBj+Sh+F37j3aoYQUWHZUKgGgvY5/AgBg7u
         pHpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672475; x=1798277275;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aoVem8uafeZxbmLZzZrwSRrPWsMXT62Fl7d5FzhDrxI=;
        b=L+O2+Ebu8eh10aPCS+0Nl+ZKRCuxItlpNUSjKQRmyMOGPS6xCRXRBqJKmhr3kMEfX1
         I8iiK4xVWJCFWzbnRTNAsp8S9B74qMc6KgobEY3uUhQ3ZIAVrvqlxG9VsXpMc/w3EsBl
         I0GT+rY4sfIYVJaJeUId/vBgEaIrTfZ+Cu71NWp5JVlzjMrv054SSgKKcn1HjtT4jx0+
         5CYnieunqWsUaipEx2i5R6tOY8ZHcNchytpyoHdJPHZmRP4AuFPkcvEb1Zamr6Xq1f2i
         loJeltIeR0GTMOXlHqhSdR2kU7J4zHcRn7m0BSdKAOKc1EKfnK2fsDoKOmM2sgClxuLs
         iZIw==
X-Gm-Message-State: AB4q+uEbpJyprlpLp2nA6Qdtem46kx3oEOI2Q0ccse1zt7vDzFnSYrd4
	iMnjCuLJ6l5/WRdN2kUnsJivhn+KwjTigzMq0l/MFtdGRTfURkkEDPPtkLXXVohHCbWQCJHj0Pv
	DL2pKjFgT6r2Y5u9+3nRs0lwYM1vDdrSnzUIh9+PF3DOz
X-Gm-Gg: AZFdTZeg4xA5r3my+eKPSbQK5k0drYMGE1sF2qUTjxQjCMkDMV3KSsZGJpB9uCzu2GF
	BR0WrsYsSV6Rbk1zZ7z+7iXbb7XnmCSQbwiJB8p1B3/HRh7NEJSSRfyvh1kJoNIonp+OT8IL48y
	aDzc6TfCXP0Zm9BCXXUmnBCUCxdK7fEuxTSprF+/ppyiamyAgEOK26IgzIzcCO9vhIhSNONrSZ6
	H0PRCG+mB5NTmhHVonvKfdFja458fljUioggg+r2uQAlml4xaUHr3SkO4/ElE8gfDIKl2lkipIV
	NfTgO9GcSmQmjRI/K0HbzJqR8RYVKXb3AmO1fIE0P2eRnkiXiMaTpkS6152qjE/8mGiE+SyROhw
	StLPWNpbjxYlJZNZUSY/87jYQim2bkAiss7Prr8FSIbY3A60wk9xXHLELmgffAnfbXibFlY6PX2
	VE+txvwG6egy+YWxEUg1IbBiV7VkBWfsMbQ9Pk8xC70K1vACt4ArUjuOX/LorlaUn6HK56X13kR
	ldjaue6h4Yrtg/z0F/3
X-Received: by 2002:a05:6214:21e6:b0:921:dacb:cc31 with SMTP id
 6a1803df08f44-9246edad778mr19450286d6.52.1797672475002; Sat, 19 Dec 2026
 01:27:55 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
 <20261218185045.408269ab@jic23-hlaptop>
In-Reply-To: <20261218185045.408269ab@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 19 Dec 2026 18:27:43 +0900
X-Gm-Features: Aa3M54qsQJyUfStzrUxNiG6pPVR8gnzs2j56mKkVDR1L9_DoAYF8cP7SZKuxdA4
Message-ID: <CAMrKeeF0ef4e5itQZYoheWWC47EOczQ+5Ph9dkCyOby9HJw4fw@mail.gmail.com>
Subject: Re: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, peda@lysator.liu.se, liambeguin@gmail.com, 
	and.amer@gmail.com, andy@kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

On Fri, 18 Dec 2026 18:50:45 +0000, Jonathan Cameron wrote:
> I'm struggling to think how we'd ever get that combination.

(1, -500000) was a synthetic example. I haven't found a scale
provider returning val > 0 && val2 < 0.

I did find a case covered by your broader val != 0 && val2 < 0
check. I traced the path with Coevon and replayed the 48 scale
vectors from v7.4-rc7's iio-test-rescale.c in a standalone C
harness. Two produced a negative integer and a negative fraction.

For example, with IIO_VAL_FRACTIONAL_LOG2 (1, 1) and a gain of
-8/3, rescale_process_scale() returns IIO_VAL_INT_PLUS_NANO
(-1, -333333332). The divisor in div_s64_rem() is positive, so
the quotient and remainder are both negative here. The scale test
compares formatted values, which hides the difference between
(-1, -333333332) and (-1, 333333332).

> That one indeed wants fixing. Probably an artefact of no negative
> scales.  An alternative might be to just not support negative scales
> at all?

I'd keep support for negative scales. For example, adxl355_read_raw()
returns (-110, 497238) in micro units for temperature. I haven't
reproduced an offset failure on hardware.

I'd keep the offset fix for valid inputs separate. For a follow-up,
I'd first normalize the pairs rescale produces and test the raw
components. Then both rescale paths could return -EINVAL for MICRO
or NANO inputs with val != 0 && val2 < 0, preserving (0, -500000).
The existing "4 negative" test feeds in (-10, -123456), so I'd
change it to expect that error.

Does that split sound reasonable?

Thanks,
Carson White
