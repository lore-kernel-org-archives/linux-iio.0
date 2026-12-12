Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797091547;
	b=h9MSB8JACwG/L3qZEumvRGukObq+eSufBqFOLhVjNZskU0iTnI2roQkAucS2NGN5Zf+k
	 YGyn9Dwov4NVO8X+ZxLPXLrFQ92fhYQDAztldfX2MhaZYMdgltkMl0nK3c4g3RTmLJdVp
	 BU7+vIoiBCsl6XhB4bLJV+Wuyb9b6Pvc1gcN/Z7WJpAAwY4zEg+NezdQPRlsvMYB7KIg1
	 n+BG8G5asrjrFzGCyWSQsLnnrVf7m+93ik/9qeD0/oNufJFYodGKcsz6kwvSWQZ0/F7sV
	 ROtE2+KCYPnu9j43ELDF6ru5j+MOaHpFHfvUq37s0nFwy++OKmTWmnm2wFqVbbzsajQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
	b=MLusTy1bME+68wYweTFLoBz/4mbnP2gFUI/I2y73uCR79oPQ8wJu/EpLggIdqwcYNqbR
	 8Y1hqcg3+Ac0DeE3fsbt9M/y1kFBRjO2KK4fanuGqeO8RQqZl63OnVjZBPrwYQmNLfJ51
	 v27ZLteML5vuKFU9upogffoe1jnvtGN7njHXXq5c8Eegx3RlmWA8/b7BmqF1Q682D2XxI
	 uywtcsVZ4wQ/HuT3vkvhY9RrfXXbB0jWAvZ140dy4Ic1U+OylWHv8blbOx5/dFa56+ujo
	 phvmydYjhCP70d1NLhBizREyd8sEPJvvTdDRkcUtxd9SjaZi7nAgy4U5qU+oPC48esg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm4w4rFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F75606A325
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F75606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm4w4rFd
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2f53aa93eso108658137.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:05:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091546; cv=none;
        d=google.com; s=arc-20260327;
        b=Ad04ZwJlA63AE6PkwF8OKsa5j0j0sXqztrU+skB0PrHK1XhLdEhduJ/05KBbv0MjxW
         gnqm/ufb8y1L+QjPuve5KoLvOvog8FM4yOXifyrcQnU2UJobelM2glspMcn/rT9dnIz7
         WIu84TOF3d1PngjFPHrzznnhI5IBG8gzEq5LQPT3i7ZXVdUX6XAnZ7tET33hcmssq404
         3NIa+PQScruKTMWdy9DsGMxgWly6roFzCxYmxC22qgEbreOrXFgx54GLDpVAxaE/8Zb3
         uYkCGn7LbDN0hl0YrYpHS+I2MFDCvoeYGcztytF/peclQhWc5y5dNHVjuQgV86HcWTwn
         bwkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        fh=MZ3GfVbcEc8gwDIjgIdldiMcFKAwYczyTA2yfqkBmWY=;
        b=O1XhwjA/9iAESntoe4ffaAs04JJ/eLKKAdyXg3JWjT4+avM4XWU1l2VI62ey1ohqBw
         +DRIISuefyV2GLmi+MJEXsLLwQV/fWHev6F017d9z7hkKQ5DBGTTrpIsow/fOJxehHCf
         9jJennHqGRcpkhmGthXW1KcgsEnerrRjqoeX0L/pYzLcH6BGECpKDHwCp0C+QJLtLywm
         y6L7A2V5DkaQ+/g6Kpci8W2+0hRzjf43bWqQnGTbfY2IGlvFsW7SSCFrhUUroUz1ClrE
         OoRwTANoDy6vllHLGGw96bdpGE218pllQhJgoThMW/K3xKsf0ZWJroN7spiSuiwv519C
         RFCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091546; x=1797696346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        b=nm4w4rFdOPu6I+FRXokwi9Y5wUJmlOlcQsXqrWq/JsUP4LXpbrSN3fxWOxpFWjkeHJ
         cDrPJ+y1YSM64fwqHFokgcSqZE4Q6QAaMQDcikvLjqaj6VgAn7QjnQ7wol/Zchhvk7wY
         yiUwQQFy7hebVSuzz+vg03veS7zKnq2T72YXOjZinMeGtYt4R9jlzzUT2EWQkymvCX9o
         D/pYWe10i1VsqNkbCt5QJKcj91DIQNu3T9GThjarKzjoP03PpX/oL56N6BAC52M/lbYc
         xWMLzKJSxgg2v9rTA2G5z0cZmRlnvB1ASwNlCikxo/YMXexNNQK2Cm6SgU5m1n6BRSmY
         VB/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091546; x=1797696346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        b=Zzmzvmi7Qj8Tj0p5HENbAW4pxAyuxqfBlzsWSpUrPzeqQlxR7s54yJnzFauWZBJVT2
         TnZcrOJUnw9T3ZNBQnbmf+lpKChV/2uqBIsa28NeKNaIfdOJNUbo6yzWBIO+pWV6moCo
         MTUPe7EuhVKO3uf3/54S/vZDFPPAzXWBDqz82qLyl/HydcadyK+zrBcFH7EQrnz4LKs+
         PyJ7o8d8gElV0oIeaPdlwMF7Ye+LuBOioFNjHxu2pNizlvU0NL1lDgZ2fda9bafdzXjU
         w6J+aB9V3OjvY0regUsBIF/bMj/+G1oob0QYzo5P8y1/D05yRN3cqNZnhPFg1pHpeSEN
         9UcA==
X-Forwarded-Encrypted: i=1; AL+hErFDskrFHubqfTXlj3tCyDkVW8fsVCeIfuqhHqp0OTnDomyqH/qba23SELwrprCnZ4X/XSHxDm2EJ4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5AZcaPFesO7hYo/GGgMGvVts+pZytkM6/oW6eybTU0Zbgg6Ei
	lajSFrS/BlrIcr4f8aQBlUnfnnLoFPtd1SxfEH3Agjpm4t98UdZHKGXf0I1tXQNX4ukWI1HnQ0F
	FtbGKdC8XtFFbodNFK7K8NI6V+WS79l8=
X-Gm-Gg: AZFdTZctOOd8CoojXI5qGmOOmuQCaveg0I/uHYr11sjRBfO6hApMPCmxMJnPvrpH4OY
	RulC1alzeTLpz+OtzcGzKRwoYctyFtKSKNHcCp6TH3X9pmkFTJ6X7liNHNxj1aI8+usWwnKFx8m
	cjoddPyIeVT4TiSu3aD2NX6JC9Z0YQ/sOyc5UWnw2E33YkhXGgH2i/Vq8G7MH7X16lCYS87K0SV
	GKEeVYfFnvpfwLS5URHQ/jZcGGdYXe+WhuSe/j6/LNCO16au5qcX4+iqM19tUSj+8iconMP1A7r
	UeOA9fJ9BIVeD5aEITt0UhHKKwMxP9/8Gwj200ZYKcKHC5j44f9kbdsLAZMQ5KbrdylViuJUzRx
	L18ZEy2WTF7qZp4ITX63TCA4FsjNLZcyUo74VVhRQTg+wl+JjdLUgTJqyqHYV3krrIRHGlqyND0
	eiPXLBYOv3XUStUl91I8haUCGNYMM7I3ju09INl3oEyCnN9J5KwptZP+bsNIFWcnwqlALNFnCsM
	coURezFF0invJlnXnmNRYinNJkD
X-Received: by 2002:a05:6102:1645:b0:7db:1f42:1139 with SMTP id
 ada2fe7eead31-7db87261e6amr1321110137.2.1797091546232; Sat, 12 Dec 2026
 08:05:46 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
 <axxsep5o05LiSv3S@ashevche-desk.local> <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
 <ax0nMf1CNgd6V0ac@ashevche-desk.local>
In-Reply-To: <ax0nMf1CNgd6V0ac@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:35:35 +0530
X-Gm-Features: Aa3M54pXZ8piZcXiSL2IjYqjRazsWoyapHnq60dvEj70yMAaCtCy-IPmmusmW-g
Message-ID: <CANGTaSpWKmiL18KVu06uP0=-oESBhj-CsMv0svxc7JaFf68wOw@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 04:21 PM, Andy Shevchenko wrote:
> I didn't get this. Are you telling that pm_runtime_disable() calls
> _suspend/_resume hooks?

Not pm_runtime_disable() itself. The action that devm_pm_runtime_enable()
adds, pm_runtime_disable_action(), first calls
pm_runtime_dont_use_autosuspend(). With autosuspend turned off,
update_autosuspend() calls rpm_idle(), which suspends the device at once
if it is active. A dump_stack() in ads1100_runtime_suspend(), unbinding
right after a read, shows (abridged):

  ads1100_runtime_suspend
  rpm_suspend
  rpm_idle
  update_autosuspend
  pm_runtime_disable_action
  ...
  device_release_driver

So vdd is already off when ads1100_reg_disable() runs, whether or not
the device had autosuspended.

> You may avoid that as I said by moving setup to be after PM, in that case=
 PM is
> still enabled and only what you need to check if the device is suspended
> already or not.

That works too: with setup after runtime PM and a
pm_runtime_status_suspended() check in ads1100_reg_disable(), neither
unbind nor a failed setup warns. For v2 I will follow Jonathan's
suggestion, a flag kept by the runtime PM callbacks, which leaves probe
as it is.

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sat, Dec 12, 2026 at 05:26:03AM +0530, AYUSH KUMAR wrote:
> > Resending as plain text, the earlier copy did not reach the lists.
> > Sorry for the duplicate.
> >
> > On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> > > Same issue with the commit message.
> >
> > Will fix in v2.
> >
> > > Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_ena=
bled() call?
> >
> > The driver predates that helper. I can switch to it, but on its own it
> > does not fix this: its actions only disable runtime PM and mark the
> > device suspended, so the actions registered before it still run with
> > vdd already off.
> >
> > > Okay, but why can't we simply check in ads1100_reg_disable() that we =
already
> > > suspended and ignore that?
> >
> > I looked at that, but I could not find a check that works on both paths=
.
> > pm_runtime_status_suspended() is also true before pm_runtime_set_active=
(),
> > so if ads1100_setup() fails in probe, vdd would stay enabled.
> > pm_runtime_suspended() is false once runtime PM is disabled, which has
> > already happened by the time ads1100_reg_disable() runs at unbind. And
> > ads1100_disable_continuous() would still write to a powered-down chip.
>
> You may avoid that as I said by moving setup to be after PM, in that case=
 PM is
> still enabled and only what you need to check if the device is suspended
> already or not.
>
> > > Second point is to move setup after PM runtime establishment and wrap=
 it in
> > > runtime PM get/put calls.
> >
> > I can restructure probe that way, but as far as I can see vdd would
> > still be disabled both by runtime suspend and by the devm action, so th=
e
> > device still has to be resumed before runtime PM is torn down at unbind=
,
> > which is what this patch does. If you and Jonathan prefer the
> > restructured probe, I will do that in v2.
>
> I didn't get this. Are you telling that pm_runtime_disable() calls
> _suspend/_resume hooks?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
