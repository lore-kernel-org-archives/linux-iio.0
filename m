Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797091637;
	b=Ue2hlGFPXBCYNK9h1MZMp1/eQMTgwxNIw9IpIiq959iYuEKdtOWzrl97Chs3jNkH9Fe1
	 49sleO+1USbcJekB7sfIcQvIKxJBh/nhwGhlgN5YXPUwKZToB08TtKXh286m4dTbAfSqQ
	 rlhmT3SsI44Mu0SPtTPHMHlLaUtb1EnHZmz9ZN+IyqDvqNKi0s+DbpcNVC8AAYbGjOMpu
	 wBflf59+HEYLEWmxLdaYCOxjyqhEr8iRMgMedfG1tgMtG9JeZ4XER2hEC0WPKFZAla36R
	 Xwt0JhGIR1fB1AlYRDwtS1iMQCXFKbrL35C/J4PGMt5X0hxDyE7TjtXS5OKZbm9wcVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
	b=1Z8rECa3D0B778n5B2xTVwCif4Jhc8fP0A4yHCB1KMSZTXE97yMkpMVeCwgdnKCPdup8
	 +4UKfSmumwQCTMRQitnGxpH2kZssr2XFowBfMzO4iw53rAXrwl7jIgxOdHCdsLlK2Ro9X
	 513SAujsB2WeVCZ8e0IobCau+icH0bGmm6nT7ECjg/hoannq99qKErBvCiqH98ZdDd/pD
	 OtltiZKFAlAe63mQb5KZhNbNeX0w6m+XbzFRNX3zGlrxSmB/e+JPmUOz4UC/j7U73oOfG
	 I1dQXS7kUibbaZO6uzniBHI8IAtyWdy3lhYP6x8/Qk0tZWfY5IgRy45LhQQwWTE0TVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnjOMstx;
	arc=fail smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73862606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73862606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnjOMstx
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99bf5aaca5eso44170241.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:07:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091636; cv=none;
        d=google.com; s=arc-20260327;
        b=sauerrUTfCSqME4dCnvBsRgKczKWrsiC/HbZZItMXFi608Z1aG6xaczEg5y2g2Efa3
         E4RtCWjRj9Skub3UB9ZRXb3l4Fv59j2ISf7MwKIe8SLu5ztWM4PCpp7PaAi9fp3ReTWs
         y5/9Kj7I0Hc2uSk8pbxm5I0YiuJO8ND0e/LcKWPVE550Y+MiXFS6PTPYGeztD9l4c107
         N6VmVjFJpDGAtjzPBRzeoZmti+S6qDtBEUO9dbLJt3E/Ka3pSfs7sZKOxJrR87ZZpRUr
         d4utMKlbIOLxKIa8UvJcPFz5NaqPLzYuBxxuvCpUxEGlJ+aVwImK9eTOyk+ceoy2cQQU
         5ZTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        fh=ieRBryzh+BFyXhXqxqOe204+tSuQngeDDPCOOe4uJ8g=;
        b=h+3qYLLdwwsyZRdFLIEmC8QbRb+utSQHevdfFHFQsvUt07AOQC5AJv9dwTQgQVqflt
         Zb+LoKUHpIUg7bmc1++8TpSPN/Jj37mJ9tNlObj8KIRgEbXxKTgujOpZ29mGCcEWpUYT
         a9jHTH42S4xLrFa+klNDzl0g3GAel2bIezoTXfrNokGyGPu1qPR3dVqPGu9dwGth/ENS
         wflw1ZGzFDDOJxgzRcd7xIROWHWcOtYU9FQxXZo8wsUR7EVBuoAmilnYF19zhc+05cxj
         mU8mDjvL4Ob75IDB3bwTLVtcu4yJPUYSLdZs8yGNGjIhrkidAfBjhRNJ4InlNg47pXu7
         DY7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091636; x=1797696436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        b=hnjOMstxsKNvHUTxs+k72BW/4rXgeEyVU0QHtACdlqaKQwvHU8wBGlFGSVZ5xKG2kD
         Hz0396oEF0nK/6DMxRTh+AgO3+TUxsUYDebLF9eIeggFUVGYpdvEB0zFDNY5f9oS0qYz
         lbFxNSAqlgOq7CiwDQ0SQ6tBwERgB7lBFf5TkIgh0/ttuZj5CCo60di1T28AWrek8guv
         5HEIo3OkxlLuRZfC69mIM49cHtFEXZMk8yq2I56yCbJ22c25n1fGyYuwde/78UKXc9Bi
         NtLzqwVbtTv8Fs+3Gy+mbhseqrNZ3LxOytG1zGlIkBcWaezbtyxfgdbl7C03FjLMR/7q
         gfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091636; x=1797696436;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        b=0+Mlr1Z5B44pIrh/EAz8peJGj9sqzTYEyBlCgmk+PMhYE8NEU4xzurkvcNWp+hZS1X
         ilEGBlUXxnWy7VzmXaZ6auaezrpuvfzG7YvWtGnlZoex32eylNVVPL3z8+4euB/qc/Bj
         ULgx1z04j6majl8YGnuvnm7oryJ8PJNqfKoMQ7JjPn9noWTz1/RLFkupy+m7js3JDD5b
         3U4OdxXNK4gp1uXU0weMHKqfy9IhbI3nrsgqhZXMSJtfITEaoa93w2V4epiWW/ENV3wZ
         91Un8jvSPpkmLSl/h9fAc6ArY2xlI6t96Lr5J9luNOGtAL/y7qjcEAUVNwe4fef5KUzQ
         VMLg==
X-Forwarded-Encrypted: i=1; AL+hErFcjEBlJQBE6k0xg8oWgXWYmvU4BTQxnnzXyaezT9d9h0dz+tyiDqkbliwpzqovigkB7aSbTXKTfOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGff9/YzpM3UoSxd7JdcjMf4SV0JI6BpMI0KtO5ieigvA/wk6sM
	ZlmfI81UiSuXcyC1BT5a9Xz6+hKVc6ubj0WTv8prnxxJmtqlCB4IdvivAGEcBHPgdZHS25zzfyi
	gLvG1GYqsIqxVreIVe/KMSShBMZgzsDY=
X-Gm-Gg: AZFdTZcM3FkNvahtFjYBo1RJoenE8YH+ZS83mavbUoUUmvACFqzMMfp9RerFWPCL2cD
	b84z+bP2b3e3vgbWrKUIEBcYq9ADS+3XVaeHQMiIyeS4flhu6r6W8cw7z5/z/jsbcuJAsDFfgBg
	YFyUQ1lYpBLr6uexjAz3J0+adtsfPnN9ilESnNhJ8C0/93YSOcRzIZdqog9VhS8KJ8ks+YHAdsa
	PQ9caQtb6TvC0CH1zw4AxTHh9RsW3Qx7nrec4d6G+6n8Dda4mNDqSKvI4LsyWkXXjtv1190fxvg
	H9hUUZs1ZiSMff2WTFvh48zSL8Yxl5gOMBWTbEWW/SUYHZOWhwbhdmQwlHxOyjN/bjuDt9oXBpw
	2bYfrHGgqH7ancJRKVARlK1ALxKcUL4JtXm9MPSlOvN4xOrFAJs//WrnDhJw1ew6uEnKVXXRpIo
	HNDzYgduHYWZnACnlMyIxEnk12bwigr3Mqa8zH12/PS492fBhQkw+ey7dNeW2SEbDNFMlbuCXR3
	yWmZaE=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7db869eb8c8mr1299669137.0.1797091636177; Sat, 12 Dec 2026
 08:07:16 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com> <20261212004454.18773a0b@jic23-hlaptop>
In-Reply-To: <20261212004454.18773a0b@jic23-hlaptop>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:37:04 +0530
X-Gm-Features: Aa3M54pXdEzf9uCEqcPER4_qlJv8Wn5F0iowoYsr0Q-tHwy1szACTmXXqPkd01Q
Message-ID: <CANGTaSrgkebpVNsjeqUAV7cciLZhiqweXDk+Xf3u3Tru3_M3kw@mail.gmail.com>
Subject: Re: [PATCH] iio: accel: adxl313: fix out-of-bounds read of sampling_frequency
To: Jonathan Cameron <jic23@kernel.org>
Cc: lucas.p.stankus@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 06:15, Jonathan Cameron wrote:
> Already have a fix applied for this from Lee Jones.
>
> Makes sure to do a quick query of lore.kernel.org before posting.

Sorry, I missed it. Dropping this one, and I will check lore first next
time.
