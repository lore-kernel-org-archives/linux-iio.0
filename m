Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151310;
	b=x1g/iWRqqoRe2ZCfwJW/kDT9sDwhcYp8sfACZrzuoS3KMMYjrS+jF0kV6XvAD/XTKM6K
	 9tlRjMTA7/uYl/nNyvG67j72HOYxQTTXf9MvbxcCo8k9yEpB/SpoxnjPD1rBqL7Z5eBtG
	 mF6Fm6BJYLgFDm/Bq+2Z0FgUWOV3vgz8L/fvIJbDWduYbdsgJqM+mLqhZLaG8JDOxqs6U
	 4vXSBP5x6LcLFD58DwLhDOwov0ghx0nzvw81H3ACpGM80O94cxqgRkfUNlHEPMvfe1Q6k
	 JtEUOqOLU0G7ngHpr9XrYcgZB2Yl6nI9ZMgfw7vCvP+oudXI2hsNpRkWdRzCy/mn4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xj3lBBxvpFIs4wcKSgMVqgoRqye9tojTzHPMzohb2xk=;
	b=v6VKI5Z21bw+zCvVJlt9UzBVUkE+2lgMjbJXsyQlKRty3W/gSr75QkYIeJXZ0oKwbc22
	 90jyPB8Z1VP7VH2IRpJhi8f7QppDTjWf1opiiU5m6DsFE5YjUjTKL0G2fGgoo4OpOPMGU
	 Hwh+JlbIz2oHxcerbAkN7/5FtnJm2yC1tJlPgXiVxaJBUM1ApavTOPyWpqtHfdRVjQPSA
	 L+FugLDXg7WMuRIpPSZyeRTutAReSTbuUG3uXU91Tp62cjtK306g3SeP5urGWKUIRLpeW
	 Qq4P94AQu3ZyvRek1oDU9j3vb0PY8+JevJQRLI3MiYBhACrkjVYtSgvuuU2g65yxpOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HljBklls;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E6B606A325
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 18:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HljBklls
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so5438356c88.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 10:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151310; x=1796756110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj3lBBxvpFIs4wcKSgMVqgoRqye9tojTzHPMzohb2xk=;
        b=HljBklls2eH+Sy0EHNsiMyaCWqp66vYxEO4K+XvHl/LilfwCKMe4VyIST8uj/mIz7+
         W1ytWaYYo+aKtB/xLI9vFR7/+i8cRpHoCLONpinyxNZKvyhkRPQEiZwqHrbTeq96Q9MV
         y50qSYYD/T3+ofLe0zasGO3I0wDch4ma2UDRE6X+UROPOvXSVFK3SthvtQgT1xMcbDFA
         yIANyGea1WM3QQlkzOs8wWa86zGYUZWHHRsI5DG0E+epURLDDyvcfRhLpetokUvIlPz1
         8cg9/R9uFZ9nJ8YOcFw25eWwrDCBRSVRGEag4E9nJ/R+g/WeSl1fscrieUmE3jRvF0QR
         NjYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151310; x=1796756110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xj3lBBxvpFIs4wcKSgMVqgoRqye9tojTzHPMzohb2xk=;
        b=rDbTC8GOmrJxm7sjawh768FFNwFGPSeHq1rV0zAzSMWe1POFkHpfdq7UijAPBgguzD
         ztUJe8AHLvxow6K8p9pydGveeWSjXgI3BX2qSNR3OWnp6aHY7c1lrGVgoKyEkFqxY79e
         eL/XJnlJMX7x0kmmGSbpvrjWHU9cRVpfeOzu+uTXSY5J3WSD92XmGQwBtWu0EXIMyMuu
         6Yn7PBqfMjWBGmQF6TmqSLBOwVmhmZ0yDgfXZmCQZ863NcIRkxfT5hgBcY35vGThnJxb
         qi01or4nhTdRwVbowkm/6OO77FSfdMRsfObO7c63i4DgZH4lfQVVrNm5GFy8kIvwBQhI
         97OA==
X-Forwarded-Encrypted: i=1; AL+hErHLpttVRpU5tkmqz8LkLmx6fdIu6VzWX5FZO+XMJyWuEnKDFFhH4orAcurIT5kvlJYXKjhjTRYpoqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IlHiZ6VuxlbKYhZ5krSvUUa8SijIUHCh3NDcVBCb1WqMCEY3/
	k2HhsM+sJQuXWEs5A8HsTgPilBVLzFvhz3GndnjohoF2bauZpHtHuvDx
X-Gm-Gg: AZFdTZc5MVSJUzBLoZHVTPHWXYRjT+6Z4/mnnJEH3EY47XM1IiP0WFxfkI02vUAPijI
	UoXaTwL9pHxRPEgGUzB7vntINNoCbeJarHxoYwOd/c05XUzAp07zqhoGsX66ETbeXfZzrOjRxZf
	gUXdSWABYCS0YjyqWfvgtsNlhWk07Oav4iUHEt68OijPNzllS5tGBtYg3aMZqgU7t8itVQ3w3zn
	OxtkcQvytIjiK9NPRsc6TYA2jX6BBTpvi/arnAeOI/akEfhauMCCTVmljnZkkHwIvj1w7PN4qSN
	Lu4adKVk3bF1dSZqDjTwF1UYvY1lrNKhdJmx7YSa12FN4H7oRgFviv6Jjwmg2Rh2zPBdTbqdChZ
	JcW43Q9YpniR6QgxBtOzqqf3eJgnGd7kVhtVSzZL6/hbPi/oyqzhZBtIEvLbXYIMyT2lTx0S4v+
	E/Uf/YrO7kkeh2V8M3i55NSAI8mJargSJxIrlzY1qo9Uovf3H1YPKgfshjs0hJ9ZDsXQeTU0vMz
	i3zihzl2f+X+bG+mxo4KUVWDAiDi6tGbMErDgrKZf5d1aMRw5zDnY0ZdTY4IEQAHyQi85aiOC/Q
	9kyEQm9wtZuCTgokK83LIHub+0I4dd2RnokTAc23jRZgeW4yFf6M1Jzzd+XUPT+loZ1NFlU2wMM
	5AE6tiOAV3ADamp8OLPC+iC8xrO16AACnY9G7EG/TV+G2EF/lhinRToQneAeWtlpqTi6mSma0zu
	50UDL3l72IB/IQawrajOa72y9G1GoVb4lhlK1+k7/bTVFvDNHkKEr+Up47Q5tqXuU=
X-Received: by 2002:a05:7022:92a:b0:143:26eb:18e9 with SMTP id a92af1059eb24-1b5568eb4dfmr51800003c88.28.1796151309558;
        Tue, 01 Dec 2026 10:55:09 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102602775c88.6.2026.12.01.10.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:55:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: tsl4531: Use device-managed cleanup in probe
Date: Wed,  2 Dec 2026 00:24:59 +0530
Message-ID: <20261201185459.410282-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201162217.111071-1-vineet789thakran@gmail.com>
References: <20261201162217.111071-1-vineet789thakran@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 04:22:17PM +0000, Vineet Thakran wrote:
> The sensor is switched to normal mode during probe, but if a later step
> fails (writing the config register or registering the IIO device), probe
> returns an error and the sensor is left powered on, because remove() is
> not called for a failed probe.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
