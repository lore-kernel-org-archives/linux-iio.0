Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231675;
	b=F7lucLe2wpNDBgGJtCM7vBaLSGK/rqTHkiAjp9QBAZji9DIgIwQem80pl3T2hC071sFP
	 dHgAa/3+/o516lgysKZ9/BA+GUSnw4qdDFwp1E3nmnddaXW846dh2XZ6Mlt3h3b0PzkAB
	 JeiywFTCBfEAas+ZtzokKxuJpFhPtPBmV3/l3fGSYfS3UBrA6xsaQ5qj/8l878CW1eW7c
	 0705RXZEF+66ZbqepDD8kYTt3JpTGpfzctAtrV0xa5daslxKDVKEYlvjVwhB04D7+LjMG
	 iHIa6p+xLhgtajdnV6JY4dEUb83mU2VRD0o0UforH3aTntx1U3g+vyVdFkztHd9ervQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
	b=f7ixuOtx8WJdWZkbK5NdUFLTOob5udQRc/yBEzUHvhXW7iwI3Kf+mZMjPuOz8laqdA8q
	 3fvttQIrTxOi30GgnO48iN5uKS7HiJkxm5Vw1vdhUx3725GJx61epXJDcCQ04APKGI2ao
	 0vQW1rhjzAow3PfCE7grm6CLNf4mrJRfzq2WNGFY3nC/QRalLFjFausKzdA/cSYlZPtE9
	 mP9ptzK7Gauf32L2DxXwuYlllUkCq+BFUg9gS+wSkpsPsrky0okUeR64OSQJnuFQ+1KW8
	 V9N/foZC28VVBcD6TWWGxT9bcjDvAg/lpfLpPM26VEp+8YOb27b45Lkv7lnERSN6TnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqJRHbTi;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD7E606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD7E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqJRHbTi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11469395e9.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231673; x=1797836473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
        b=dqJRHbTiBVbQ21xyFzPQg4RY/zKK1+uoOIWbWAfOQ6q5nkJ/unGt5ckVb8ENYIjGdh
         ipAeslT7ZzlhjxO8RqJzX3+HNr84dMGKWQsiwXSXCvW9RdWC+mzXxuZKUcSKMvCe6OIh
         iu4UID6VqXn/Bafu8z7oMyAbV3FEBdL5hE3UPI+HY3gwLMgaXzJxjiEXGtKNlhNnPcw3
         3Iatlev/lo5em0minM7gLU5a8NM/bOTDBI7EJ/c5TX99dANspjm8CL58WV71DD+qHuOp
         xTcTAx83uoOx+GpyKOW33KIl8i2X8q9QaTLP4dqFApCDYWw2K42D6VHt2ydWqhQhACj5
         neJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231673; x=1797836473;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
        b=q8NrcpHSCH4AaNf3zMdN8NPjhlhT9reEH3xK8Hh+Dy2RcUxItRmrOKFVL4hOa0/eSb
         Ni1roZhzYJdGx7j8o5imOqUX6MVXbo4Qqr+xmW24dEBamRa8JRQL/7LJpPF5ZM/Vhz4Q
         COEicR0r+KMhNBs5pR0Bw/08ktrfxe8YDfIBhV1kSITpfnW7wL05hVlgWC+pdR3y5M3x
         ipm+J2vnNIqoG1zU3RQHJh3zCAkYVBo2ZsCgiYtAfQz31eMpmnm5I9Mkj5MMYcnd+xIo
         tZsy8u16+APbl0x1IBsAKGN1yaFZA5xzgqxLKc3KdCW7q2FxTUzlhV0pqhUF3UK6b00N
         rMaA==
X-Forwarded-Encrypted: i=1; AL+hErEDmtcw8abOOwduRQr3W4JIF6+pcwZrg12M4bv0qQl6wdD8ULjTkwHisDsIJvVlYUQCKsHURIXd4IE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZmbbBLtizyjxvIxIAVrMbfOXCNHX8sJTdevTfnOC5sBB4Ojga
	Z4GUZXvvNL63ElksRPYpZr+y6YmXNG8m6tvzNyCDk9Mc6Z+WdCBGb4On
X-Gm-Gg: AZFdTZdt8e2EQfjbhizFHQ6iq+tUm87aBmikI19b9qSF8BXvMAKYUOcIg59kbiNwtkF
	5yt4BE1Hh7y67NoUuwpHRm5NE13TZGlbgfvyugx7rJnTDlAAWocbF9ZyHpqn4xcu3aL8GOj4nEa
	d7Sg0QrAPgubalz2Cg1XoT4ibnMCkElPy/CFcV/GyZpVOyzD1T2RWBiiERmgrCLdbrCjRbNL8yB
	tNhZeTGZqHC9+hsoeiJ9L0+DdWDRlhRAQZ9QhZmBVMdVw9WtLctS0WotgS8s+Mg8pFhsodmimQw
	MEp8nz8TsmI1VVyw+OCoUqiYX0Icyrp5TmwANKWQeZgPomdXo2DoY8CNAbK2d9Zj24CNTfwBk0R
	hzeaaGOlmcidCSTCDMDPjclDLfG2j/ucM94l9Vtj8tmED4mW6uAl9Wi/leemqeZEcjFq7jqGG33
	u+DV36OPW+C+rZjST+1FHPDb4xuWE9Rtojaml69+AZj4E2S9L0xo9y+/MQyTQkSayJEb0+w9lfY
	uucdGf+S6W3hJJDMGyFGnFN8BhFtN98f4+8PnzH4BC11H6jc+BAQFEbo7oyjbGvSN9XXR/sJpvp
	kcViDBTUZG/xiYsQVnVHEDsaIGNvHa7Ff5ZbZQ9XDLNk
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr105036495e9.23.1797231671294;
        Sun, 13 Dec 2026 23:01:11 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm69909475e9.4.2026.12.13.23.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:10 -0800 (PST)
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
	crofts@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:08 +0300
Message-ID: <20261214070108.1262207-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267334@kernel.org>
References: <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com> <sashiko-outbox-267334@kernel.org>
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

Thanks. Going through the seven:

1) [Medium] pm_ops omits system sleep and IRQ suspend callbacks

This one is deliberate. The driver is runtime-PM only on purpose: on
system sleep the chip is left in whatever runtime state it is in, which
matches the vendor driver (its suspend/resume only stop and restart its
work items; they don't sleep the chip).

The concrete failure modes don't seem to apply here:
 - The IRQ is not a wakeup source, so suspend_device_irqs() masks it for
   the whole suspend. The threaded handler therefore cannot run while
   the parent I2C adapter is suspended, so the __i2c_check_suspended() /
   -ESHUTDOWN path isn't reachable.
 - A grip transition during suspend latches INT low; on resume
   resume_device_irqs() re-enables the line and genirq resends the
   pending edge (check_irq_resend()), so the handler runs, reads IRQSRC
   and resyncs data->close. It does not stay wedged.
I've verified an s2idle (freeze) suspend/resume cycle on the hardware; I
have not verified a full mem suspend.

The one case I can't dismiss is hibernation with actual power loss,
where the setup table and IRQFUNC state would be lost. If the
belt-and-braces form is preferred I'm happy to go back to
DEFINE_RUNTIME_DEV_PM_OPS() so the chip is force-suspended/resumed
across system sleep (that was in an earlier revision). I'll defer to
Jonathan on which he'd rather see.

2) [Medium] read_sample() can mix sentinel/uninitialised values

Correct, real bug. cdc and base start at zero with no validity flag, so
an initial read where one register is a sentinel subtracts against zero,
and after a recalibration a sentinel in one register mixes values from
two calibration cycles. v6: read_sample() will treat a sentinel in
either register as "no valid sample" and read_raw() will return -EAGAIN
rather than compute from a stale/zero half.

3) [Medium] auto-enabled IRQ + handler ignores ev_enabled

Correct. I'll request the IRQ with IRQF_NO_AUTOEN and enable/disable it
in events_on()/events_off() alongside the chip-level IRQFUNC, and check
data->ev_enabled under data->lock in isg5320a_irq_thread(). That stops
unsolicited events while events are disabled and closes the probe-error
race against iio_device_register_eventset() unwinding, since the IRQ is
never enabled before registration completes.

4) [Low] v4 changelog vs submitted diff

Fair - the changelog wording is stale relative to the final code.
be16_to_cpu() on the aligned __be16 buffers is intentional and correct
(no need for get_unaligned_be16()), and events_off() keeps its
synchronize_irq() on purpose. I'll fix the changelog text.

5) [Low] events_on() reads IRQSTS before IRQSRC

Correct; it should match isg5320a_read_irq_status() and read IRQSRC
first. I'll reorder it (this code moves anyway with the PM/IRQ rework in
item 3).

6) [Low] events_off_action() misses synchronize_irq()

Right. This folds into the events_on()/events_off() PM rework Jonathan
and I discussed on v4: with the single manual reference and the host IRQ
disabled together with the events, the teardown action drains the
handler before dropping the PM reference.

7) [Low] double runtime PM get

Yes - already agreed with Jonathan; events_on() will take a single
manual pm_runtime_resume_and_get() reference instead of the
ACQUIRE_AUTOSUSPEND + get_noresume pair.

Thanks,
Adil
