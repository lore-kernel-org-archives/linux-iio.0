Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996199;
	b=Z0TWsb1Ho9XQWBtM+KIGxOFCsfk2V76RDxmSZaiZedIgmfcGSSOUeWfWRwi5p5Etwzl6
	 5gt4UnLitn6OmEtchxAhmGZ+yzsPiyFGqCi0WyQav0HjErvLE8UChx1UroGC6fy7faVTR
	 xezUJio1Bu/SVlNph3Uc98KU0KfpOtaMCkltK63LbN6oLLNz+Rwo8Zy+KMKDYqMIK4/Ds
	 uppxidk26KcwvvYqwND1QNlka5sOyqCuMc5Zi1KvFpH3l9fhRqAoL/dCVjxwHk3LHCPrH
	 Wg3VdJSiw9Hzric7r0FaMfwGtWMj0wT6jZKWi2e7bddwX13p0oIaOqidw6xLJ75lxqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
	b=QVqrvSnYvabPQk3F4mp6BrgNdwwbbJPtVOwkLr5oyOlP311Gxys45IEMB7TchYavZRoF
	 9+3NbKqeyaD3S95kh7q/hSWpTrxkFbrbZ+2gRHxISDmke77XQMiGNaMacotl+Gw+ilzIN
	 6+g+8j6Q8AUVwwmfCLh2visxbXCsxgnHl/lOpLJZvFtKXjfyi2T7jRFvalQh3JTzA6YZk
	 Yz3828EavNqEdOB00q6fsYVLMWbWp99bw5bJwq+c83UHkxWgzPXpjwgdmQDameSRb7zuf
	 lWwoLEJG2wXxwrquAhvLw5KGSQto5BA1nfAKlOLL/GIq2KSJMLhM7k91F+3lhubwfrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FBD606A334
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 03:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681ed7a1f78so1222230d50.2
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 19:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996198; cv=none;
        d=google.com; s=arc-20260327;
        b=qjCB1kBdpPqWRW0/A4lLq5yZaFjLy+6eCsGN4H1fbiACawzN7mIcoSzyHNiZ/kyuB3
         EyjrQ1reZpl/wtXxzmUeboJphJVL4is5tfewdeq5g+UtYlsy2D4xwCfiu/b4bKImBigV
         wod1efceMmv6nSSNdVRmscAXFm5ziXIWAboCqA6o74juEBZ4CCMaHU3qIEiFuc39QncL
         jmdv8korlDsdjXEGf0aeraxxvTGqYiJmVuzy/U5ESplDb/L+X2a3aQXGxzYxZ0mMCjvz
         5OTv1kybDWUQERjWxDe127PPXYJN/zEQ8ccK2mAH6Ny92vheQVJ3/dTolZNO7Hbco3wR
         9DRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        fh=z7342AFvXs2L9jieSch985omDpjHZDMgEzyYRIIOAH0=;
        b=jlcvc9otywnOncxf9n3CiRV+gW/SmKBZIriDoZfmZjoTvnGp1/tkRUXgVjMePLJi8s
         xYxlT8tmN5fBZycgV+GUVvT00CdQMruc00bqlm5A8IvFZa3oLTR6MgP5/pqTMmioyvBy
         KV5QD38HMcYuEDPHFp1sZdCBMIwvFiFQaxrZTgy5krlJFrFGPoPJrB5BC+b449lrr286
         uFfGsbm/ftVGQqw7MJbH4ataUJK+QloqN1L7xkXSMufoJZQg14BY/4yb1ZSRXVlZsYws
         5/JJtTWEAd6S1WRLjYNMKJVYVS0SLAYy2pXuou1Awd79iglBGG3rlj6+OQ9es/MWzbWZ
         PFvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996198; x=1798600998; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=XIWldwYaJBxO5V1zBMTOPx97t18UgvAK8iC3PRx0OP9W5rBsy07idgonl808M+ha9p
         Km+gm4KR+5gMhjbl+hE9SRx3Leqjgv2KZFVSbrFDOukq76cJodUUvNNMP9CxafXFrShT
         gUcSfNV219fw+WXmFbsO9LIqhnZXVbd2bRNoYDsXePyNevqkiXk77fEtajQ6bkZ1dUwg
         X2/gtWQfHHXa6N+ZODRwCl4EpNrO6hx6ZnVFqwYsthvBUFRLOw7zfTVEiWmuXwnED2Qv
         ZU2Y8yYwWJi5PwwiiyYKrsEi3tbAZD1nrEEwCbfOBIRRkG5MbjaYJwbGFPH0sE7XNNtN
         55eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996198; x=1798600998;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=wduRKyZgE6hvFn0ijKcTRPu31tCYtNjTaVyZtLSZ4+gq0Ukl5DnVp3aLUQR3nFkJYP
         6YBA6HfMHulhvEWVIqA2R2t1ht6O3Kua/u9WmH/+llWCeGBsQqqSaN44s+l8A+ESkREU
         lCqyNVQ7s+MRGtv2CFfHReEw8GHm/14p6Jc5rkh9p3VWFBVAp7TwKWjyuwq9dGvHDoSD
         VsZzKc8R5TBXPy6opKV1AGp3ALpG0DEr0+/VthbYzeLi7akr7hJVtoGRBVGLMMClUUPT
         9ozO6goyHCjS+BDLwntMvKdenKg9D3AHiQTnh7uGzaIZ7fdDfkHF2dnx7pS3oBj9MXLY
         wo/Q==
X-Forwarded-Encrypted: i=1; AL+hErHY2nJVU2BAsfakrMtJJqnFHbhRHpTid39tF3Y9BsO5rp7eo3I8FumDJKTnEDegAZBb2E59LJ9nERk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFefbNX6bgCOqdDrIGVfWmS7POs00PeU0J0ynqqLuSx+jQJt0fM
	iB8mdlC1I9KzEJchDHOc5cuwZIZvMpgPkz9Fp5/jjoiDWZDb6zooqkTD9/3UrML1Farq+iqoPgx
	UzQUA26cpK/sUeQJ9QvwY6y0cIsHgFn4=
X-Gm-Gg: AZFdTZe59bTnMlo4526YYM/axJXUNuT5kqeB1Ggttlitr7eI+csXdCizO4eqqIW4XJa
	FPeXMEibSfqAZ9X19N2iy6zIlcBwEHbPcZtxOQPMEqlgrYqxWSOgO8lAOS9ghD3uZFhhiNXY/NV
	nkGD29N92m4Es2zi3BqqX9fM2mttl3o5AOpMuyyrYIqx2DsKv5O0xmnR0GEJXZKChvq7O5+qqKi
	nVYSKSUxcGo/O/wM8QydKGQBfBQ354JF8+lpdb/px6Or2dZ2YYwv7yTiD3gndSL34wz1qrmdJu6
	ZLbCWMGGPB+3Dzc4yTpa8VInb2ZBGwwZy6sXp3Tqg5i+rbI+pg4lSywTj3M57rCHxK+WpG8gl34
	lkiCeDDUB/zNPafJHEWoGZBanG3BvyP5u5b7eNmUrOqL+bfv7Ms+raGj5DSNJchw5/siaiVQnuA
	vLSwe8R58m51yZVW3096FlOw5fcGdUWY7TkJoyHCyHD56ApwPDTHnw8QYsCn5E0T/hOeRsl6q3p
	laGtHvqtfK79NJzIWTQgpmfgxn1ZSixi1bINWSig7s=
X-Received: by 2002:a05:690e:47ce:20b0:680:c374:8ea3 with SMTP id
 956f58d0204a3-6820e997cd6mr1107453d50.4.1797996197761; Tue, 22 Dec 2026
 19:23:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 21:23:16 -0600
In-Reply-To: <ayqae2076puN6E8q@ashevche-desk.local>
References: <20261222111101.389-1-luob87709@gmail.com> <ayqae2076puN6E8q@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Tue, 22 Dec 2026 21:23:16 -0600
X-Gm-Features: Aa3M54rR_ZUbJI5aM2-O53xQLtaJAEHMPgCWw1NT7lJzpd19-Mzm44Slw-POj1Q
Message-ID: <CALa7h7EH85YCS8jvWZGapHv2Dap0OouE7OY82sMvMnvsj2W-xg@mail.gmail.com>
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with info_exist_lock
To: Andy Shevchenko <andriy.shevchenko@intel.com>, luob87709@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 05:42:51PM +0200, Andy Shevchenko wrote:
> Write message yourself, use AI only for the translations and may be fixing
> style mistakes.

Fair point, sorry about the wording. I'll rewrite the commit message
myself and keep it short if a v2 is needed.

> Also have you checked if any similar fixes have been already sent to
> the mailing list earlier?

Yes, I searched lore.kernel.org/linux-iio before sending. The recent
info_exist_lock fixes I found were for iio_disable_all_buffers() and
inkern.c (fwnode_xlate and iio_read_channel_label), and none touched
iio_buffer_flush_hwfifo(). The bug is still present on fixes-togreg
and testing as well.

Thanks,
Bin
