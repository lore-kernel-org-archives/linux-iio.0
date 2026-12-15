Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325087;
	b=Q0fisnFVmYNxauJyAV/ZXHKEDunTASr5W3rCNFhVjFfy9rm815LKJlOZknz715Zy5sPc
	 yliEpBC3ziQyAksjACSv9dt/mJmj/7F2EVQqjiuB3ZuqwTJUuTZEmPfTF4KQ9aKILWDwg
	 +acAXOlPv/DHVwacGTSyt3oX0WA/+hy06ZfsPPq0kWAyduP03APe8ymGfqrOtdurYRy02
	 n66jb8aAb8Gg0DVw+juE10MmmQnkGd/8EuqbccdsFOzM70xzpgs7+C+YGh38AhWH7D+RB
	 /ph6nR46L4sDZwWys095IPyXa+7vSpA7WpDiOSSVCaXbqQTjunb5vgzxeIfpU0lwDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
	b=S5IoGbXXnCH5V1CLs0c/0BYbHwp1C9ZjOIiUf6fC+GGPJh9U1mDhi3Yn8/VCn74LLdqH
	 kkwQSkkKOAPzUvQoazVfBRUuCnis9f71/wJkcS+Acex/SjCIygTBiTaadqR1elpzTi3Ov
	 D6qNTlvcWTezyZVsEIDXG3CoeGaO/9167segV1q3eOeKbY15K1srjZ3+TNdnugVdnXCn5
	 XHkHTE0XBaxDWg/aV9eaNte+TsdUKZulza8/QAuQAyPUxLkL07eLD0AzMM55M8Ntqqfta
	 1NdR/duBYDXKhF26iPWqM/odzMDFXnRz0ZhFuK4Ebsv7hfKmm2cBSIu3wDxY/XfsjMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C67E606A322
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 08:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C67E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so3966355e9.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 00:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325085; x=1797929885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=G8qFzKI0dpeLgVZTYEygX1W0fcPSwWZ0JysdYQDapWGC2V6FHuv2fY3Ed9AfQ/MKxn
         lXj1dJDNvGi7aMw7Zpn+8xMzFrLvKT85QS4SKz72DEWWl2JhNTF0mX9cRd6kyoUVR8YT
         xbgMBoqH5o3gBndQuhjnMFRPeRZnDcDvhZNwFEt6NoKa3Ad0W62xyA9A+Is+169a8AA7
         Jn1neN4V3fKZnYaEKKxTYxhqowCuUCn8ca5u4t81jb+p/lAjDCQy63hdFy6JP+hkT46v
         l6Bvv7/6vkAdKpgVcYWOOJPkkoAZzXZV8Vr6xA9SvcGK7i3Uod3dFENL3yP9dlXUcdu3
         Eg/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325085; x=1797929885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=HAWjc34bilqb2BqKwB/p/kdANDhTs5kIgJBry0XolGQq3V0ObMPXc1ieDcMfGRZtOB
         AebITBab9nE/bdf5Egnndx/oeyPSUNjaqzglYMNLJSsXehKJvaZeDzKHqaNd6KYnaGj2
         2XkrjDML7Utb0bfpBiM75TLGzFkqrXoSaM7nSHVzaWZiFdOM6VybgyFRmlbdUM8i/5E6
         DMk/9LPxzuHkfP0ZXeeOBWSWExSa1INv4jv+ZHAmUJ0yUF8jq6Y9yMIgqXvjHk6/e5uN
         9yKeavSg8PknGFhZKpQv8gO6ViLOPq+T8xp8nlSvFAXCwUmJ/27Xt/Nz0+aA6l+h8h/7
         xkfw==
X-Forwarded-Encrypted: i=1; AL+hErGYclPke4/91+RJVQsNQj+FKwRWcwUWJPNh8714LBHks7PkqWqH5DDn/d0wowDDrHkOGTnHI1u3qCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z+UzmuAo+awkIrz62q8QeWbci8+iiueWWQoA2L37phuXB78hG
	4/FeV+6VbvEd8aFqrcvieYb0xEeXQQ+zcUtyfWDxgxN22tOGBG/fKfI6
X-Gm-Gg: AZFdTZfDo/oT4MINX3k5nN4/mY9gquIw5tSrcNMOarvjbAs6NhP0lpVZiH8r54kxvAL
	956DTn9haqjt0thyen+o7tXMmF5iNbqG8O1tRAuw8JrZulgWHNzdkUE6vz5nQemlH96BBTEUvyL
	/+rgWwYBYwO/kVUP11ht6TSKegi6CZz5sKr54X2FHlhP9JSYm466ImtZWdnj9Y2trF3FYrXsXyE
	wOdRKqCp+/ue6BidPpZD2Jl/gTgZvjTODQ03r7nC37E5rc6grWyRF+zL8JQr3I7JS95XYN5gUIs
	m+Sf0YsM84JZ3JdgvoQdB8IfmAxtcluMaeTFcU76E0/nSQvt5CSc8/v6FdbCWr28zTMJdbyIbJW
	6NnQXm5wO9UUp6CaOxONQzcldmUBlJ7bhSHMEsC4lpyo7VeCVUKGrBQOFuCL1UYEbvOF+0dqonA
	sN7sSWEDv+KVogpsBe2XpIMjdS4Aa6eqQnk8QqG8YnLJLqNAIxbLJd3YKBzEsGX7MwmREH/9F1b
	QNU6u0fRsUOXA/3+w9RWmf3dr0GDyOEp6qKQZHbWUBa2gyW6UKW05VowP/AIGkPIyY4MeZrp/Cy
	RKqOGlC3GSOIFW1Gea+qrCXu5E0/IqbJy8zBgW/O9DoVsks6fgBodASRK2xapS/rHMUZygSLWuf
	y2lqWepQN7BOzehd2ipZgX7TzPnurtyCDETRKxasgaEU5AFGcdqU=
X-Received: by 2002:a05:600c:4f83:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bc368cb864mr151457325e9.23.1797325084807;
        Tue, 15 Dec 2026 00:58:04 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2259931f8f.17.2026.12.15.00.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:03 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 08:58:01 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <kfm3rmlpr62yitcwhoh6jqrqpretsbe4u35blb2r6mdbrjwxuv@yzojepsz2mgd>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <20261214041146.48b5f226@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214041146.48b5f226@jic23-hlaptop>

On 14/12/26 04:11, Jonathan Cameron wrote:
> > +  clocks:
> > +    description:
> > +      LO input clock. The clock rate must represent the actual frequency at
> > +      the LO input pin. If the clock source is divided before reaching the
> > +      device, the divider should be modeled with a fixed-factor-clock node.
> > +      When absent, the LO input is driven by a source that is not described
> > +      as a clock, and its frequency is provided by other means.
> Other means?  How?

Well, it could be a PLL or a DDS output or simply a test instrument. The LO input
could be hopping in frequency as well. Will have this description text adjusted.
 
> > +    maxItems: 1
> > +
> > +  clock-names:
> > +    items:
> > +      - const: lo-input

-- 
Kind regards,

Rodrigo Alencar
