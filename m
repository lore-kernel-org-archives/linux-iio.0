Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231664;
	b=VcOmQHG3r/lrOiI8Y6XF3w8V2FP0zGBOo5Y86Vat1ZdwNxr+0Rn6h0M/y/6qqvB7RUUs
	 g9n/KkUI94vZsOj/N6msQPQrfRjqUHWTt2tOESSdcYFQG9mgqQDYH8AhPOvv8cZ+QzmTh
	 Wf0/uf4uEtCEyFPmQ0MR8uFuuQkC39pTnTPY+1OwaeXsEBKV0RDgcZnNc3h50wdfAIsMM
	 PeCvkiBizmZLYWh14d3nZgu9v38kJ62lHXlWrQuSWyjqiumQz3qC8ctugXT4wcowVNGbd
	 SgXzK4ZwTpchPAIz7eIskcpuOf8GeQQ55xkIaPURz+14h6v4P7/2yQv9KNFPeWeBUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
	b=rIsaOQU/usccBTcszNhqySPu4Kdp8GA3+VKYpsX0uGXo2Jspygf06xZ4ioxlB7y+8DXg
	 QhmBVQxlPYjXjUAFzxi6h0YBu2vcJIPAbRPJH8b608eqCmk2AZSGqBwXlsSb24/vKzId7
	 YtxC8zlvjLfYPO5ktk5bOCmRMxAJxd8FEjp98lTVPZJ+HNIDAQMoP9oNYAuiuWO7YYjEO
	 XfKqkkOdCopEkb9An76W8uZcb4CGtfMNmNzniXU1sMn4WaEWW5UW6azwgCDtPoyN5YF8p
	 uRgY5qBTRFEbE49a4u4ofk9BJusl28kxdmlqNMxSqrpO2cq3AvCYFuuc+SqddGAkF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB418606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB418606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so24813175e9.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231662; x=1797836462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=z491H25FXcsI1tdtFfc3gw9+HIPyBZc41rrT6PzgaT7xfSyWSfXKBRHnsPlhTFVA7m
         RnznxuTlqQ11FUTXkmoCbqS2pPZL66F/wMGimUR+hHjqcAR0uqQEK6YfVp9qR9iUHGh+
         QKQcc2FO85D9xI4FnW7DeF+DP4RK3mEvlIrpCutw4+sOqA+cr+Di6rqnJQqpk6+0AebY
         cB3F9WTTY4sI9URkqGfxA9Y7PfW57Ja6PcVW5g45FR6AQzxBfIERiMfSW84gog3TDu/w
         p5zm1ovAxZ/GuV9BWF+oNnCb9z1NSewg5jMnkKrkyN4xixMwfSFn7bUGZ58Qh2BPgmaD
         e61A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231662; x=1797836462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=MuouycQOaWQuzs3QVsgzDsgpglwWy+h3jUGCR03YoVe4dfU5r6DAdXlKynnzii8ZVX
         Ps2AvmRVThGk//yQoBKrNJjxEH+OWOs/SkZ94jZUX7sOlD1mcP0Tr1OF9TOkNycb5moM
         4oKnUj1Aor799Si5QM3exX5mWKBMAzAI6RGkZabZNK/MxmAlfHryQydflOYjFGNRXF7u
         2YB5hbmop2QK8uM50rEYRI2zJZkC46afF5KbQbH0Q5jXn8Cd64c/GgtEhdsVB+wqKzRV
         nsAkVkME67Zsv7dWcQmyDxVSVtGRg8SMzpoz1Q3VyXPXklYs+Ob8Z4AUTQoh4IleT+oU
         bf+g==
X-Forwarded-Encrypted: i=1; AL+hErH99yOxq8EAbaAtj3hOTkDlyXjovIwOiP++QnixUxHJTxe/nzNfP5o6HjqpnYJZw9NQM9Xxqz2Jpbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kPMgGXrHF6nwVBgUISZctbnan62TfPXzLHGit3lUNqg83dqe4
	WGrk1QFlTe61comjLyGxsNpRKnv5W8qJrr4y8LvRIm7OxFjhLv9fc1ro
X-Gm-Gg: AZFdTZc0cvhVub3d+E/0IVtRlQskQ0Xg6yP3iGkGUxVEqOehExBe7Tzu6v5ntqMe91U
	UQdvs7SEQZdirpk4KA+AiDnbVw1nlMYfe97xuiC4l8dJx1mqgso5QYpBjh7djdwwtmhDtUa3q3x
	Q4ejc1izx9f9XwmngtRw1QQZvFe6TkW0UDgajp7uJXTxuWtQL6FT3lfbXUoDHvbSUMs2REwWYdS
	nq+E4sZ0BqylVVQc0jfT4ySs8nGpg7BdSKVMr3zohdsBNgWyhI8xclXAwpXEg+X37D+ty5GzqNu
	SBWMjYes/abGaPPbIL/4vLiqf+FKBl8tFXI6KH5bQ1iEcqSXLccjcUcvFOuL+d8iPCQAbUQNNta
	Iw6kjiCtJJxu+kifHMfpgpm21C9F4ihBSv9+xh/PPaw3oQAHVBBujXE6g7fxznytRib2viZVBUg
	RYZpTDjvXAUEbnSPtnCqhEv4qSuUaRa89BnEvptJuKe3irX6sVKZOmHRvTEbBNhRBeopD1gZEBC
	vsvCinBBtCg6ngWGib6JahuDKkl/uFyI8c8fjAg655UJnIkwyRpIStFqzj6e9qTa87SO7zoO5bE
	oSs31pSRv6Ag82/uWWdKZHT9QzopYGER+Zk6phrB9QTYHdt5rBGSIIeRyc8pSEKRpg==
X-Received: by 2002:a05:600c:3f0c:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc36784daamr99464705e9.0.1797231662177;
        Sun, 13 Dec 2026 23:01:02 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm245685605e9.2.2026.12.13.23.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:01 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:00:59 +0300
Message-ID: <20261214070059.1261562-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233226.61bf353d@jic23-hlaptop>
References: <20261213233226.61bf353d@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:32:26 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> The comment about still open rather suggests that we aren't
> really ready to move on to v5. We are at point in the cycle where
> nothing new is going upstream anyway until 7.6 and merge window for
> that is about 3 months away. So plenty of time to discuss any feedback
> before moving on.

Fair, and understood. I jumped the gun. I'll hold the next respin until
the open points are actually resolved rather than carrying them forward
as TODOs in the cover letter.

> I think that was a reference to stuff that sashiko tends to focus
> on where it points out a sequence leaves us out of sync or similar.

Understood. I'll let those error paths just propagate the regmap error
and rely on the reset + initialize + mode_normal bring-up to resync,
rather than adding compensating code to paper over a transient bus
failure.

> What's the purpose of having the marking? These flows are not complex
> so it seems unlikely we are going to get obscure bugs slipping in. For
> me that means the lockdep markings bring limited extra value.

Agreed. I'll drop the lockdep_assert_held() checks in
isg5320a_read_sample() and isg5320a_read_irq_status(); the locking in
those two callers is local and obvious.

> Given you plan to make that change I'd have much preferred you did
> so before sending a new version out.

Noted, and sorry for the churn. For v6, events_on()/events_off() will
take a single manual pm_runtime_resume_and_get() /
pm_runtime_put_autosuspend() reference (dropping the
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() + pm_runtime_get_noresume() pair), with
manual unlock on the error paths. That also lets me enable/disable the
host IRQ together with the events (IRQF_NO_AUTOEN), which cleans up a
couple of the Sashiko points at the same time.

Thanks,
Adil
