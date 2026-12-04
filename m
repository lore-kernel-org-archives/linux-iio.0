Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416101;
	b=dkXBuitq+Fr/Ktz6PK1GQ/FmXsytMJorAri+xo92E8YnQgsMmTrpcJnIPmL6Up9zmnEz
	 zHHM3/JClFLTcOxYUI9sG/scv4QZvSOOeGxksVOhYAFUzt9xpAo2nlddv85hL1JK5vUE+
	 n0xl9Ot6VZJIAskkEmCoVacktpru4LEWbzxYr8TZrVqa69HdQSHYvE5pj0FL7+VmoJ2CG
	 qgZ0EL2ps7ONingMZKjPCWBYffZFmbhnsk4eylqDHcjnZmwvt7ZYWIHHFBjPS9f5Ue8Al
	 cIU5ctbqicx46jrY/R1XKfHGRUlV/3DqY05p0T99fTRch/q8wJK74kERQVK+/WF0UPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
	b=dcww5Pjule3jOm1MQpCAYUF93JGT9VOS/aXKbgRK6wjdc3HWrvYX/88YQ1vV+Hgjg+vE
	 HnzS1Sx0MjDJ2CRDyWU0DSoljAJpooVl6b66B1expO8imnUV4Cl0abzRfFK+aIe5JZ+Hg
	 AILe9ViNVMc6mVskrsAwf6EIzFmNif5+ckZBKAG5w4QOJVDQeiPQcYQTR51Vt0FqrwbM6
	 yYzXwYEPE4AoIZPtqxujJEx2akVaTfvuZamdJKL8jgSpM6hY/T/eKOsNTe94HUEFKc5Vq
	 tu96jH1fre6Ovg7MrWxmAElBBToKZ8NJK/iZPhgq/QBrzk8g6vRmDl06ouKktAH3akw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoPEmjRe;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9D3606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 20:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9D3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoPEmjRe
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so1570125eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 12:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416100; x=1797020900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=VoPEmjReKnvS/WhiU0CMpHQMj6Jn8bpu6li6shWe0FgtdaO9nOHpAAzx0h/8kpiAYG
         Ie+5hMKSqJzztHseyf2EpGqP/ssMp2T4TZGieLrXr83pqM6Ym0Sq3kY0ueyyCUJQnF3a
         mt7Sbu0Hgv0L1V41UWaa/jFQpxXGiZOYiRK7EBhoMkBH5CfIz8suF5A6aUYYw6eE+F3M
         qfvsUMp9vSgkxfsX2R+tXM7v7uU6OHSDiZw/SFXroYgpuT1KHuaBM7Tgid80FkgrhTWQ
         NeNGFkO5HLxR9+v2l+aKy6LcRzt55V4RrIEMXjJGc8wYnSGxBDPUYc5vEgi7F/6euFxb
         T/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416100; x=1797020900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=BRzOyAlueD6Qh87wjR7lWKQFfVBCXJpcKQtFu+Pv2cpphtc351cLVnHOAElVbQVcn9
         WE3xr4oB9JgegGmmuS8+q/qzea0/nfnnu02sSkQvLQmR1P0OHO2M0SFUrtA4ChbNZ7Qz
         tL+9cHSxnVjKLdWaFMvFth932n3lVHhW8LN0DvRMPvUpRiGiitHvrUhcjbyoqHvW4JhM
         9Hsj014Caj59IB6IAXw9CzDM21P1N8k8BshLnvNC2PM2SDlX+9YNJPCUVFAPQoD51CFA
         MndaAeY/Ah0qQp2AA9IaPJhc4wBTREuCW/rOV1b+YGAyBZYkKlH7sxUsYRCdF6pHFU2b
         2afg==
X-Forwarded-Encrypted: i=1; AL+hErEMlqfTta0UOaaplpdOYmrHUAT+x9JmRvz7IoFDL1rRojWkgptpw4rf2NwmRJWIO+PbHMIlIw72yh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGauo0JjkURcQzPt1MxIXwDnoULNW6/MnGF44RdvEL7orxV7y2E
	7er15VRqQMNMfTD4fryLqkNeB0SzBJMoai+Vcuf0dQma7AxCJ7lpL8qu
X-Gm-Gg: AZFdTZcPkYppGCVmCGMiicmBZOmbzJDwBsMxbu23EHKEexfKzVGfSER4fTKb76CX806
	NxSF/9HH7xvBQBKArz2up4FCyZm7pDUiqfxYrH6vDEQi3QDXfWXT+ArZfmd5zPDWSQa2YQX2Zgt
	ByaO7iWLGwh0KUZqfR/37OZiS3pf0T+Jnz9PeDtNzI26rvuXK69MoMfiXJM5+bDXRdzxPl1Yk9h
	PmH52PmQxGh9GJfTf0JdFJZ4SbMUEcOOeRH22dOzUXuym2beW079Mc0p/R0w2GD1pEvSRRenlbv
	UFV3XWp3oa67WN63JEqXQvTZVHbRyVCp7IGz3aX81b4COnI4BvDcaLC2H6jD+K4n2B44tFLbIHy
	I8UvsP/WBHdV58OMJE26/pcdlr+KmgDgxQN5ZjuTTY2Ez1o7SwQjrRq8xynruzQaIlbdP13POy/
	jHQ4d7DS7JRIyCQAoXPP5XXkijopZ8Hfd6x4MjAOK8L+iHbgkpb3uQAxuOovheCkvLy3O+nYSPM
	gBI42ZXM0sA27pL/CH+J2/+oe78CuLAcMsMNzolmM+5z+LTJhPU/mYE9ji2pt/R9B0RehXxQQVN
	JzZNqBSSBXIdgj95u7QcXHwnT2V4ty9Os8VAIVUok2DmxSTHvbgrzM67YlmQjuuVEPQiU/Nu8mc
	ZSTnhO6+Go66qk8zV5Reuhc0lpqG6vJP0fWzyOzwUhqdqnzLJzH6YDbkfr8uk9nsIT1+l/QVOHq
	zhL4vYVOSFovLhi/s8gRFZv5fVoUuFc77AlRK+Zq70EQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr3927116eec.2.1796416100048;
        Fri, 04 Dec 2026 12:28:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm11312791eec.19.2026.12.04.12.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:28:19 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: akshatrawat095@gmail.com
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Sat,  5 Dec 2026 01:58:07 +0530
Message-ID: <20261204202812.1049983-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204111238.425-1-akshatrawat095@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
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

On Fri, Dec 04, 2026 at 11:12:37AM +0000, Akshat Rawat wrote:
> In rockchip_saradc_resume(), info->vref is enabled before preparing and
> enabling info->pclk and info->clk. If enabling either clock fails, the
> error paths return without disabling info->vref, leaving its enable
> count unbalanced.

I'm not sure the count is unbalanced today. probe() doesn't release
vref or the clocks in a remove() callback; it hands them to devm:
vref to devm_add_action_or_reset(rockchip_saradc_regulator_disable)
and the clocks to devm_clk_get_enabled(). So with the current code,
after a failed resume:

  probe:          vref enabled (1)
  suspend:        vref disabled (0)
  resume:         vref enabled (1), pclk fails, return
  unbind (devm):  regulator_disable() -> 0, balanced

With this patch the error path drops vref to 0, and the devm action
then disables it a second time on unbind, which the regulator core
warns about as an unbalanced disable. pclk already behaves like this
since 560c6b914c6e ("iio: adc: rockchip_saradc: fix missing
clk_disable_unprepare() on error in rockchip_saradc_resume"), which
predates the devm_clk_get_enabled() conversion. A following suspend
would likewise disable all three again.

So whether resume should unwind at all here seems to be a question of
what state the driver assumes after a failed resume. Jonathan, do you
have a preference? If unwinding is wanted, I think the commit message
should say that it trades the leftover enable for a double disable at
unbind (or the devm teardown would need to know resume failed).
