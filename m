Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685324;
	b=sG7rXseQOKAGOoQRRwYggwplUIQlrggelju2PJpS90XVEtPBn+Nt65sf08WfuRMyD2F3
	 2QU0R/md29RVwUxiUg9uiItvBgFX1yuPiuCt5Jy9ygahXhAioUKxEsIeaHTtN7/fbaQFU
	 DnxAWOzRfWzB+UqCQTQRLBI2q++HkPkO4A2ziBfLel44BnKi5sw8ixx+oSpTW+XIxT3FG
	 eztQaB4tZLqPwulmM7LO5H3ZrnVtdad7GRGl4fzcpUMwM6JKa+hAYYdOQvV0XFFeaArp+
	 Z94DIT6H0hQmhZJyAcvO7u2rklSrZ1vzbEIaJKfCRiwWaR8zX+35QjRG4zvZBxpte7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685324;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PTaOuBXN2ZiGCbsl2/xm5qLJFKVL+dSIuLOzjnQgq/g=;
	b=EhPvYeCPCzgDJhdZSM+DQtzvGPdo1h9f8ns8olQuFLcamOysyyydOOLRs2NUDN7CcE3P
	 MIpgwDPDgHRoV06/xdN97uHJGbwAa/6kt4GXadlH8JJksJHya+m7MoyJ9y3wRgRtfp5zm
	 wKSf2tFd79FSl9/+tgXsXAEjB/W4uioDYiWbJtN82c32F1xGnMKRx9WPKAJhNcvk4YMH/
	 TkP/3DKQdSrsVE+BW8O8M6+8tzvwb76STy+zB1U8N7usmuI10swdvf1myFkcBmF9tmUgE
	 133Zlj7LHidE2R9j9QoEeJHHnXNE6OB7XPaFRSnrcsVClAa7T8LZAIz2IZ0QdSqWU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFDC606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 23:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f8b7b943so1667011a34.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:15:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685322; x=1797290122;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTaOuBXN2ZiGCbsl2/xm5qLJFKVL+dSIuLOzjnQgq/g=;
        b=ggA1Ubo+c1EBAKrUktXIjjyHU4sa5600KdrdWOHYa6GpCD0/Er3QNubVpe984K7fbj
         Cog5XTYZ7z+uKp3xHTocgTkZ3hfccR8ws1QCq5K+M14PQDkociS7goBPklSk5ReDDMyE
         +8aGWTa06qir1b/fqUuEyEIGLXEUmq8BNX6yAV97LAtitHNTu/Pa/RA+vCaN2NZG3ctI
         ul4ohh4lIHpPlDNYXQA1CgpGjx1Eey4NQMK4zcqYUCiQoVKPOJRC/SJeeo1pvrFpMBxP
         nqcZlWubLR1YcOzaS9codpovflF8EuH0sJTN3TVGG3B/j4WsiEF3MSuDuyjzC5Qs+xsV
         yUXA==
X-Forwarded-Encrypted: i=1; AL+hErEOZ/EvEEeI5Rl5uiXqrjjdj3uLVMNAt9SmmpQ9yS/RCRYV36M1k/FIBi7pFAW3OZc0xmDbw4U3elo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UrOslS1wVr1SQRjBQff4qJsRnqy30LfjKGdTrW/CF8b/SKS1/
	RWBcbZIGa4RxhcZKeRn9tl61E8rYAGkwG4V5fjhtcNVlMD5JV69050mL
X-Gm-Gg: AZFdTZeY9ojDBdV7aM2dX0mMwDTz5IV2wre4JJjoDP35570T2OVNjdTZEedJLH6ZUmP
	pKfjextMqWODyFVDoopZTxL7MJOJW+ZqbQKQUEE3+xJoszTAcaBfsXckF6shJFn5OB3a1qT3HFe
	pjvG5ERTbr6Ir+3C9rydcIDJtr9dL3izPkacYkt0AnQkd9UE00NjIhC9LaoNOuJzPgbQ5qAlCXv
	T7Rh7EvDaX00wBKzl1TF7ggTlRTruCvfmlKSest50g5DkNWWxM82evoMYeikhztz1DEZdarjBVv
	HHl+8og2ngqXmAkhPPqKrpjHjCK28zQfVdPwDjYS3VmwBX42h278aWykwseEcHFsZWKB7q4eGq3
	MRr1n19aMWaWHtptAccklfv4xDyczcaW65QCgPh0qI2ajPLEHvICszTxvhnvbqk4KxfGCSqsbvk
	KXlCH6VVKmGMKhV1dTPz9s8dxjVA/o0SL2PbzmiIlxmkbPLqt18sUT5yrTZlLN6J04h6LiARxIf
	vXYKKyWEyqfl/lxwfI3vsp50pLpyKDC+AVP5c3oicIYpufZD1n84ZKJhF+D/cz6nIn27XtY9P5f
	f8zoHSZH0tXuDhzgb7HaTtRP2A==
X-Received: by 2002:a05:6830:310f:b0:862:9fb5:82a7 with SMTP id 46e09a7af769-863f8a0b73cmr11876845a34.21.1796685322625;
        Mon, 07 Dec 2026 15:15:22 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm11409809a34.21.2026.12.07.15.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:15:22 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] iio: pressure: hp206c: Drop the unofficial ACPI ID
Date: Mon,  7 Dec 2026 17:15:21 -0600
Message-ID: <20261207231521.617772-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axczeUBFZV3gY0dA@ashevche-desk.local>
References: <axczeUBFZV3gY0dA@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 12:30:17AM +0200, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 03:15:49PM -0600, Weidong Wang via B4 Relay wrote:
> > Found by a static analysis tool.
>
> Not really. With that being dropped,
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

Right, dropping the ID was your suggestion. Thanks, Andy. Jonathan,
could you drop that line when applying, or would you prefer a v3?

Weidong
