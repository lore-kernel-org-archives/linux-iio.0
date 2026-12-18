Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634284;
	b=NbacErSbImsHsczys0rrLSiRr8agIr7L1BIgNXDDnkAS+YZI+9hWg9q4DqpHv00XITug
	 HWUvM++T8Enx+F+D2pyIraNFk2TmO6c1HI6p4ZG47RfT8Nqkl5own9I132Z6aOB6c8KIm
	 HCplZdEzzdMs42DGfQpLQw9BuU6X3IHqS+5KA25C+PmJr3nR7EsROqgfzicgPozs2U+v7
	 dVlzrZFm6jeg1P+KhENzjDI+anoqEhxk7pe5Wr9xvAKuEzcU6vtGYUUUoudw9uqwgff6O
	 YvaICs5uELqXW7mUI8yinAeeUhMz24ZBkJwLK4ObljPPpmelF55seH/QmFjUBK4hchg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
	b=VQuc8ctu8+LEIterHp0xzYjjxdScnJ8BoIIqdTqfM4etrW9F1LL4YEUrGeX+/MTd1ZTr
	 pF4yCT1ZjdDhEVZNS4E+25cfu0sbP6UxYJfz6pMjH+8vkJK8L8nzlGg/xYQYjvWXZOM0G
	 ogi5o+IJk8LkycJmatVD2nnWR9HUKNUhDKioZusXaxU40LEFDyeIEMlUPUhJ5qMr+jHkV
	 MIWL0fKaQGf16om7ygKT0TyjyaPGFt6b8aW4Q8p0y067g1cTmto0eAv7f7PtHYnLAum7+
	 eY9hmkSqoQY4i1c6oO2fkjEblXmMZg7TNBbtzX9JoW5mnMQCM7vc0U7HjzUkBEfbLgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo3rTNgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC41606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 22:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC41606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo3rTNgK
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db14851a97so138594137.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 14:51:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634283; cv=none;
        d=google.com; s=arc-20260327;
        b=pv4jtgVAiSlU6Evdz4MBLMQ3samc2pdiUaj8ApGx1u1tpUauNlivQE/tXCK02ZruGe
         oHTksmvlgXm32l9uFzQJUCXrVYmvk0+ADOKwYmW4JdiVqvqK/dAjxN8hTTcKFkVPbeJ6
         IPollduf2s6gkPaKVvm3GXXro/PMt4Vv2teva/941zoN/vqw2xFWIgDtzLXdoj6fj5hn
         +9j3OaK57ySkPvh5aQFGkChDa6ZCAw+kpZ1hrBswfwO5nmqEka2Dh4Pdmiqp00SIiAQ7
         c8ml02VgCV6lPxz2SLyLN1cYzWr0Ik1v+S32HsSe6rwZN7qrX8lP5qHguYTTuzwv7bZP
         dpCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        fh=QnH0zkepS4rrXxvqKUCaNdspv4VrTBQUHbtOftXmelU=;
        b=XCRDClfd5ma5ZaGD/2gm2cPfIckY/1mtNnWAsviiErSJQnSNNSmjQbbXT9TAIWmhsW
         RQgX/GMa90c0+5FOE+AvshQR1YCbAP5xrTNrQMYdyYym+fJftXevhIgzluQqbQ6JDXLn
         WbBDUkTuGNd6h53e/wlncr1BVfhgs2AtHOuSAsYGD+5p2zguBsrwauo+AZEqLw8+oqQS
         /jojYLivrqlO74v9XESufTULtOHmfnOFR8pyUwLiLaBRP5p2XnFFhurO/XkvpxJK2ugo
         Vk3YhIoMnnDnbVP7SvzaBpod3HhKiULBMELnGQxs7shmbrewdRS2yKrLCl15JHgQEj/E
         r5Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634283; x=1798239083; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        b=Vo3rTNgKw+XR+SrcfTRVk+0Mnf0ySSAxZuIM9SkpWnXs27tgvAoV8OfFL5/NRF4RuE
         EKFoDhcoM5hVPYbuzQfpEV2h40Hk4cmmrV9P1C4dIq7vRCZ99H6iVWZ4tMg2yi5TbW5v
         imzvdwMkAu4FDOUb9elkFckCHGVwe7jiEjqMAr8KIEiRIO0Zu6cABGmIoc5oW6odscI7
         QACCMSuDsv8vVlcPLkvAG5Sz6f2Hxpa3+BYWGx+jpgpohJS9C/VPG5zL5D3ybKje6lMT
         i7JZ8bWQn308PtJdsFSaklLJ93BbaDvqc4+K1zwBj7iFXFd6n1vVAhcd++K+2UaSBRWN
         hKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634283; x=1798239083;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        b=qXR0Iar41UztqVNuue0ZF0bBOEWPmP9LzQSPYnJ2boZ5Cp9U06mBHLdce5oERDNEzR
         1d3wiZbSgBYgyfNa4lvQTUdfOjwgd7NflFgaHKkEeSMIZLHoOJPXtoprJ1Y3VQ3XD355
         5AQFvFGPXTOtt7cLBMfpGrDceX6syit4aLZ7pDJwVBeKNIiv3HQABAzVvk9jkyEQGMdl
         +YWLqpx2298ZAWy2j/IIAVuGPE2QFQq6mfIUsrWr47OmwUMz42lr3jWvKHKKhDJo/boB
         QHN0YeQInRFHlGp0L5E1JFANBDzFcxFKFDrlz672XCmCUddPH8IlClEo8WAy7w5nOhD0
         CEtQ==
X-Forwarded-Encrypted: i=1; AL+hErFbwgOvgMYu6sdVeWsAEhJew8EgqB5RXl62qeh+66CmNJUvdCIZeadURx/4O+OA4IcfysV4m4Du/7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDLL4Cj/xAYGydNHAdHulzcc/Ezvlu0eFTRESk2x96MvktoJTU
	9bZEbb/Dy2WWpZ0DTYfARpOlOjo+b6l1j/FQMSc/G/Ba7o3w/LOsxJIyUZpfZpWW//wiikMxZ+L
	D3bJVFMDYtKe9D3GkTTl/ReF0EIa5zio=
X-Gm-Gg: AZFdTZdddgK2Hcw9tBwFMvoUNvHfn+W1IdZbKLRh8FzPD1mD/cXmNUT7uwB+tgaLDgn
	gKKRvtydnTJsTHISrD93RYS+bKVt3HbWFUeUfTEgHFCtG+0Bc8iqbxRNkKqbcAtV+xGaubAs4/f
	DMMUzvq3FH76RpU16cVHjB1FZuwLs/iNLNLgyPdXRvr+kDmKSUdvbk7dqd+fRvLnKcT4QXFcqkx
	sLbYE1D1V5rVSw0Agqoja1bv2Lla5Iub0NjMllTxHMC6rG+PmKBAsDzUDO69dlEDYzNNlSFUPhN
	fS010QeSod7shyBWYVi+b7sEC/jyYeIB7NJMtHiglhC+gj8w9cT92hpK6WstfHrjSpeeZxYsTF9
	E5t2cGn5hnq/OehOaem4ceVZ0nA8LVndH45izfEYubwbtukOhOsp8LSGWO4AbErDsj5545ycop+
	uiJx/x0koznIIHq0Gd0SQn5kZLvdT1GyWCYZzxzfiUBgg+0h6ZAh3GULAvK65odETWqWLg2oPLt
	GW1Ysb/IBKTaeJSHSIYxtolp7IjVg==
X-Received: by 2002:a05:6102:259b:10b0:7dd:89a7:160a with SMTP id
 ada2fe7eead31-7dd90338e08mr28442137.1.1797634283146; Fri, 18 Dec 2026
 14:51:23 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com> <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
In-Reply-To: <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 19 Dec 2026 04:21:12 +0530
X-Gm-Features: Aa3M54q33vSx6UUe645VtUkqeBLvgb2jdEeeX6NdKK2aB0V97KfTfFixidiB6J8
Message-ID: <CANGTaSrZjKvmrJ=QW5KBid9yXH-D=+i2BTSsc2CLkFEGTyRJpw@mail.gmail.com>
Subject: Re: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator disable
 at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 3:13 AM Andy Shevchenko wrote:
> > +     bool vdd_enabled;
>
> Can we use regulator_is_enabled() instead of this?

I don't think so. It tells whether the regulator itself is on, not
whether this driver still holds an enable on it. If vdd is shared with
another device, is always-on, or is the dummy regulator (as in the
warning in the commit message), it returns 1 after runtime suspend
too, so the second regulator_disable() would still run and warn.

I can add this to the commit message if you want a v4.

Thanks,
Ayush
