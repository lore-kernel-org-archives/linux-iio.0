Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529021;
	b=Bzlm5rlcQqwEVIYEuYTjXvfwzXhyrFvLXx+vn/mmTnuN7oMxw+yFHdMfQLZOrRqweSaW
	 Lf8vFrVaHR7hZnyG7/tNeiXxiOqcSntSSQk3m3xEcLVNHV2d99vbP/dD8wNH+AXFZeUyy
	 rEiPztmtDU0fN5A7WnxHHWBbPKaBHgs+Iv2E0zXRSk6P9SlreLLUJzUAm6gZOacQEiX9s
	 PAqFT8i1wG+o5WdO3Cu1qDpWPf6yu6i2FxbFqGj/mILM7IObu21Upgql4xKkKnTw3SJDf
	 aC7/qm7PdPB4SMS0EP2HNxwhqsPBNxsberdm0/ZYFCAmEhhfMXokvZN7Zv30SZx1oaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IXoHuWa1i94NQHzkgrfQsvckmDsiC4BzexuxTlQvM8s=;
	b=fShHob0b2GoZUctVWFjQN6iFHzeSF4jpQpxvjCrvU5odFSSylczUKPW0oC884r+ivw+Q
	 8+q4DyPpkhm+1vqJ8ZprNdUgGAcZLcwY/y5MGdZt7NyYamWtpfo5ZCdyJIe0nANH9FFGn
	 C4yf/QVhwdb3PIFFFG4QkTbkCybEZaHeoTLzmUHxlXi2arBT0+Z95xSaogrc8auBjhwgt
	 qH85B/r/as+TInmjRh2voKv1YB19mRB1vb1q1HV7FAzzpuVx+XLRL8BpWmYI4C3JZDv0D
	 eRMDgiF5U4aNLlQM+A8tVfEWd4mlCxI5BmipRaTHwnLv+cXAQUoKgeG0tuD3cY2BldA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVYYwB6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FC7606A337
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 17:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FC7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVYYwB6j
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so635515a34.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 09:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529020; cv=none;
        d=google.com; s=arc-20260327;
        b=n1nCNy9p4wpHJDRgnOf9+Q/5g9F4vYwWMNV53P3spfnKnzlIck/X0l+CGXx6g1PonC
         DZw+X8hvCO+KqYd3P1g/5WURaRy+zjUFg3GwIyDgI9EfsxL0Cn6hgC4Rd8/PqOmvb2fg
         4WGeKVqjyXRqRuEuC40sQUBR4lSkidEjTuzjV/NH5c0tM+FBXU9FxVDUM4ZQKigLMwaA
         wcKdHJI8KMw/FRUT3URxNKw+CH3xADmjU+ya8HKGmE6+Pbw1xyKkwVuKihXNPTXaEjVX
         06KQy+4srFQP8dsMWfQC1rGWwIGAv/D1mZuM70L5XNrTeCXawrS8gJpRuxtWUPiMyHSo
         Rp0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IXoHuWa1i94NQHzkgrfQsvckmDsiC4BzexuxTlQvM8s=;
        fh=nPnZcqUjQO0TKqMNXk5yd280YCjaN4yjTyNoWput5es=;
        b=rq7zA9u5yEl/+Su9dGaiCBsTSHIdrthR8fiLYwhdklyny6f5YM7xiMXTPkIrIv038T
         RP4DFqPHKu5FNriX92Yf48BVJXfo1obbDk9WG9H9At/J6TloNMHvJedH/M2+WjMPSa55
         6hsZZPbrizah/fCTcvlytz8/wjBzGPuIQAYodVQIPD3TWPSTfrFSA54MSdoowuiED48R
         p3ik0u7L2CYShKD3/sTWfG7VLmhg8shsmzGaAmnS/aZgVVIiYOgpPgNrwv7v+ToMQk+B
         rKyYx3nBowz/0qLYqh3Y13TMdYhqXpeJybCjJ0OCalEna0vIICFscQ9I6KPWUGqBvygO
         47LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529020; x=1798133820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXoHuWa1i94NQHzkgrfQsvckmDsiC4BzexuxTlQvM8s=;
        b=eVYYwB6jlg9ybFQqZvUECy1Q1V91C9zzhgp2ICxlGK1WBz3qHLm9RJTLZJXh29MKyF
         VgshiZeVcKkJ0BziJOljVO6W7gSHNJW2yjMOfpCXP35KeOouwV05Iy7yTBoeQtqBLHEr
         C9/DysTDdRt1tt32ZJxkg+NHUrzOSI8uWvUs45q3nYIGxZDBbIvEHXRI8hls3F3JZ2ev
         CwMBJRxgCDwXThBwjqCoodLAPDaXUxNemt6Bnn9HpBA36EnQJ03VUnB3O+Qb2wqGG6zL
         KfxGRVvwF8JTc/KsTAGk9KOmuqBuPgm1ycgpXIckhXF6MgOrv2KpHpzekr9xvjq5DgOa
         sTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529020; x=1798133820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IXoHuWa1i94NQHzkgrfQsvckmDsiC4BzexuxTlQvM8s=;
        b=lWfO3sWYdUfvNF7cXb0ZS0SAh3NxYxX0QuldZR7TJP3ff6hLBt0HEQ8BEAEZevLTvc
         w03TwMqEm+UHQnKWGv72Q/oqcAmHeyBcC/i89HtnJa7wKIKewnrb8krTpYuvr8CqQ9pn
         dhrEu6V7/BIlCMoTu+v0jFos2TfI31kD6G1EDeJL27D9jfdChzeXn/BSa+4wZLZJuSQ/
         PWmETdXzRMIPcPCzmf81KVSKYsv1ufSuFMi9zYwfYqOo+SivvYyyv3lu1kBFR3P/AUWK
         /VfqF+5MqwFUnQw1Mn+RUm/KSDIGkzxBXNMC60jMsZmyRO43PVlfYEHR9EuoRB3YDj2D
         xFYg==
X-Forwarded-Encrypted: i=1; AL+hErE5swEt57XkXmr4n7is+Mq9konB4Ozjx6vcKtkx9A8u1+J8QLlL5LhstetESH3SdR/201NA1rm7Mqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQDhquPZM1zEcOLFAlwIKIGb642Lkyg5GqLOeZwi+6QnVNVm95
	K2wxvF9LLcjDW6Q6IZvxhFklwQ3kugd39U+uDEgjgbxS9e8q7GSNJkgFaTsvJiPtvCu3H/tn7NX
	lrBTWuRI7qSiqfgZACn3I/RKfkNrfSCI=
X-Gm-Gg: AZFdTZfiQKuQ2JbWQ2A55eoeBz89Ck5+4e3o39fXOv2Z5nNqaDi+/22uJEHXTjTLeUg
	3+3YLxNKz7l7idp1Ieia2LfkZ9q9/f/h6QfFlY1PW0iZBaw6XHq7rlgiOr4HCFhsCbyu2WzBENc
	IpC+4oScCIen3p0zeJKg5U7TtuocfyXSZOyMqQ9tm6Dt7VrwLk/QO2C/xKitCzh1rlYetllGqzW
	Z7RfqEGFXQu/i6YWorBM2X9LHQ8xTTQnchaJ5e03P3zNjpxMkkRUQnxDKRGQjLyl3axZXG1xQDx
	5GAcMwPDZGBrUHUy2sz+pv6VHmZe26YmEXhliRm5rZ/X3vpJxjvArslzY3aD02U3vB5XGtPXyCo
	TDgUm89h6KVRXSNCnnYMxes4mMzIag3qNruqXkJrndwsmx5rJR7fPN8smuxVBbmMmBlMLEIlGhR
	I6yAZMDAHxNQm8AsXsp8QIZFxKxfqJFKFWhz/qS34V3de2EnVyWg/jeDNTB2W6rEU8qw==
X-Received: by 2002:a05:6830:440c:b0:864:43d2:f8ea with SMTP id
 46e09a7af769-866304f1b64mr1419069a34.4.1797529019689; Thu, 17 Dec 2026
 09:36:59 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-iio-htu21-octal-perms-v1-1-db63b0a61968@gmail.com>
In-Reply-To: <20261217-b4-iio-htu21-octal-perms-v1-1-db63b0a61968@gmail.com>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Thu, 17 Dec 2026 23:06:48 +0530
X-Gm-Features: Aa3M54rjDidjV3_zOo_t73m3kB41H50Ijf17naBBvSaA8b9lZPcj7D2g0S8huB4
Message-ID: <CAFqz8LLhPU3Ta1MC6NXybEOQ1bbsWSvwFbD2s4f211NTNPr+6Q@mail.gmail.com>
Subject: Re: [PATCH] iio: humidity: htu21: use octal permissions
To: thedirtypanda001@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> -static IIO_DEVICE_ATTR(battery_low, S_IRUGO,
> +static IIO_DEVICE_ATTR(battery_low, 0444,
>         htu21_show_battery_low, NULL, 0);
> -static IIO_DEVICE_ATTR(heater_enable, S_IRUGO | S_IWUSR,
> +static IIO_DEVICE_ATTR(heater_enable, 0644,
>         htu21_show_heater, htu21_write_heater, 0);

A similar patch was sent in August and invited some comments, please
have a look:

https://lore.kernel.org/linux-iio/20260802012329.9877-1-adinata.softwareengineer@gmail.com/

TL;DR: Andy suggested using IIO_DEVICE_ATTR_RW(), so battery_low could
use IIO_DEVICE_ATTR_RO() and heater_enable IIO_DEVICE_ATTR_RW(). The
callbacks would need renaming to match (battery_low_show(),
heater_enable_show() and heater_enable_store()). Jonathan also asked
for the commit message to explain why the change is preferred.

Thanks,
Vidhu
