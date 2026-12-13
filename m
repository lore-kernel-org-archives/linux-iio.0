Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176045;
	b=RY++ImdfutzXD+dBKaYEp83LsSh/L/iYdkZfBs2RiPOsfExoNqjM4aDkQ0RnWDw21rNZ
	 Qy+VQHaNLl/nA08WkJ7j98JZw8uwW6/fM2N5PMJGF/fHeHzqLQIozy7jn2kaB4KdeAxZZ
	 NglnLpn7QlYiSKuMt6Ff7df6j8bI/RF2Igz80Cex4u5etL5z4+UUnk3XzrLn4thRWILO4
	 GKGvTq68iF7G5HFTg9JnYNl30h/E35U7SDA7cT25SHjSg3PacFixRyVfYAECL170UfuPV
	 D341odO5EkNoWEcIMN0jdb59B38hP2mRcyjwgb/kiW5PhSFafO1v45UOrgCxRhvgvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
	b=Ja7kIAjbKepbYrvb22Pu7iWjkIou3atQ56pa6J9rATEUMeKa7GkE40T19wFzf8i46CTD
	 FJ2ON2kMSBgA5vngxNhFkoTJ/DS+sdKNDZCAt1cOdsd2a/6kLaFJGmzPQBK4TL/P6D3a5
	 TOuJZ5+cAcxs3Xjzoxrc9E5YqhSUrRWTPkhljO9XQ2jLlG99njjXIwN70plE6Pzr1GlGH
	 LRDGPOOQhFSJ9x2rcsuUFnx0tQaCbdWvvHq+SGOAQAR2gzFleeIroY5xnZDZxNmDV09DZ
	 1WI+Nq3oNReYKNoG/K23BpN+cjROIzUbb16QxArd+fnE9SneQoKAZD1iE+th7bBzbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhUoEAro;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6199C606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 15:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6199C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhUoEAro
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3866a784546so3259554eec.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 07:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176044; x=1797780844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
        b=DhUoEAro84bxXItovnni7b2NwMWOLDnGWZvi7/2qHvY1kuDPAw4wyWOm4MhgsEwdTE
         0Qc+btA8ISn4KIM/ynnNtDVsWeXoWHC3I5UCxbrxnQhWnXiJxR/IULivanMrQ38YvvSU
         O9bsgBajIbNCYJ8XXGhIb0PP1Ssb9H9zvk5dOzV5QaKQ//cfnEYwdXBqb+TwSZNK0s07
         z4akMMkOwQ7eE3TjO/Jpx/zOAUlPkMF4ZJW7R9UER99e92ISpwR33ohSiMu5QXRwBBv7
         D5R+DfmCj9YlEWhjd2M0G0E3XVGPk+ECgX7Tept58m4jKgBsfQkkTB23QWzDsE0JxESP
         KXSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176044; x=1797780844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
        b=b39W3X5tQyVc/ge2AjqZxHMLaE3RgHWkTfQq8AuF9i84fwbsPcMhIKnYgkq604JeAm
         sZUQfG+3Uyv4laSOzpETPqAEijzRCMsIdFFN/v4Xqd9Iu8fcs5qDNYDRF7kK7t/iSK0i
         5HrrQXTkmtiXnVSgOt00051Qy/fPvwhNH+C/yBGU8waInKFq65Ynggu5G5Rp9BRLX99V
         QBYUMJySxlqGYS3cWf2rHpL7+3p4LJHkjtgMH9W3OlRfZQoss8+sJ0PZDfYof80Qtck4
         ZLcR4BSaI/z1I15t1VnZhGynvXXbUV2x3i0AeAfAG8sjtz3tKbUnxJFR48ifw8flUZXd
         naiA==
X-Forwarded-Encrypted: i=1; AL+hErEtm85ZNvsZhr8ELywZCh4rJf34kFLqw8joK6xxEpKVjqvqjtc/WGT0NuLJYTusPcQIjxjku/KWkss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYp04b+b2f6pKZnmPnqM+AvEKISMaLswuisO0JZ4KdndmQLQ8D
	KVtTQPNBNtk3hcokUUuam47RI1YH8SmcD2UB86uOhvDv379++HyzIbqr
X-Gm-Gg: AZFdTZfSPCsTTGOSToMC9QTLSuL4F3+znIw4/ckx14/zySpEQ4LTrN37C934ZvN6/35
	JwdV4Zh5j6vUl7BGmVJ7mjkBZM4sl70c21gZ2UtuiBFkNu0pmaayyJ8u12+Konrl7FbnS7cdnpd
	IQt9FNsQ3tTncc4kueDrZx18dVAKx+UL40sErEgzbNQVS+nFmuXw25IllPMaArC4rAucQiFpghb
	7MV0w+QL1XLkgO10KpvJE8OmqUEbrNJ+DYaaICc92lplbxd08Ev4om+4bRRWthNpjAV4JqUPSwl
	EmWvnD5JFnYzukOdLO3dx6TrWUm6J7tpKuRUq3QfmdFYFiAHwqngKHw0hyAjF55oYUfksCr/grh
	heK0AU3GNhlJCppZaoye1emmUsh3WsMdk6jFrVqWIcsDVJtawgUJhLv0kfKAMVA7WcgBYhfDBaU
	hqm1eUNuJQiebtpGmi5s5arwnSO8cdT9XJDdY3IrWAT/d/1U6xf8cTI3RDbGqOMdVoBvs28k8c5
	iKun+e3t0F69OfrL7LHlVJs1miTBltYt/0coX4S1I9us0X6TKDux+NizbD84XwZCI/CnNHWRWJp
	qU5VZcQwETqPyGeEcah+2LeCqlFbHPryjd0l0cXf
X-Received: by 2002:a05:7301:380c:b0:385:b8f4:755d with SMTP id 5a478bee46e88-389f636ff6cmr5312408eec.20.1797176044456;
        Sun, 13 Dec 2026 07:34:04 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm15267748c88.12.2026.12.13.07.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:34:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 15:33:42 +0000
Message-ID: <20261213153342.25892-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6v9o5r07vpwgLa@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <ax6EIT5BAMpcIOEl@ashevche-desk.local> <20261213121926.420249-1-vineet789thakran@gmail.com> <ax6v9o5r07vpwgLa@ashevche-desk.local>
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

On Sun, Dec 13, 2026 at 02:47:18PM +0000, Andy Shevchenko wrote:
> > The conversion replaced the goto with "return IRQ_NONE", which skips
> > iio_trigger_notify_done().
>
> Yes, and why do you think it's a wrong behaviour?
> (Note, I do not know the right answer to this Q.)

Because nothing else ever brings trig->use_count back to zero.
iio_trigger_poll_nested() sets it to CONFIG_IIO_CONSUMERS_PER_TRIGGER
and does nothing while it is non-zero, and iio_trigger_notify_done() is
the only place that decrements it. Disabling and re-enabling the buffer
does not reset it either. So after one failed regmap_bulk_read() the
pollfunc never runs again until the driver is reloaded, and nothing is
reported. A transient bus error becomes a buffer that silently stops.

> Yes, the difference is in the returned code. And this has to be investigated
> using the IIO core behaviour and HW behaviour in this case.

IIO core: bma220_trigger_handler() is the thread handler of the
trigger's sub-IRQ, not of the BMA220 interrupt line. With its own
trigger it runs from handle_nested_irq(). With another trigger, such as
hrtimer or sysfs (bma220_info has no .validate_trigger), it runs as an
ordinary threaded handler. In both cases genirq uses the return value
only for spurious interrupt detection on that sub-IRQ. It does not
touch use_count. That detection disables the sub-IRQ only after more
than 99900 unhandled out of 100000, and after the first IRQ_NONE here
the handler does not run again anyway.

HW: the BMA220 line belongs to bma220_irq_handler(). It reads IF1,
calls iio_trigger_poll_nested() and returns IRQ_HANDLED whatever the
pollfunc returned, so the pollfunc's return code never reaches the
hardware interrupt handling. What the patch changes is the next DRDY
interrupt. Today IF1 is read and the event is dropped because use_count
is still set. With the patch the data registers are read again.

Whether DRDY stays asserted after a failed data read depends on the
latch mode, which the driver leaves at the chip default. I have not
checked that against the datasheet, and I can't test it without
hardware. If the bus stays broken, the IF1 read in bma220_irq_handler()
fails too and returns IRQ_NONE on the real line, so the existing
spurious interrupt handling covers that case.

So, as far as I can tell, the return code makes no difference to the
trigger. The missing iio_trigger_notify_done() does. IRQ_HANDLED in the
patch only restores what the handler returned before 5c27f1332282.

--
Vineet
