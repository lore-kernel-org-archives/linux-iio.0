Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883353;
	b=oqTJpfoYQ4qxOl6nPFBLHKo66UJdsq/LNAHHUwDGmxssKx2Gs9qxyyOFAYmmVC69vrdV
	 U46/8npVt2/xN2JFdIxpJuCL9IaG3z/Ce0D5Gzu7K7U9SPM1Y5RKQya0q3vWZ3nO/HNE0
	 bzMNPTCiH+1cCCCS5cxeoXv73Sjxsdm0ZdVZvAFlHieyzQB6qjBTg0NN6nG3O5MiA5LYD
	 Mr+1LQ4/tbVqrQzsbg9RvcEgYRR55VdX73wq/hkc2iwP57uj2h9CQZPWGH4RR3bVZKx/V
	 DFPLhmSHWkO+s2bEj7r6rwc/5M5y7trxeFVYR3Ddt7QefhqQ/p0Ey2dyBszn7WqALhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
	b=QM5H6Mx+ddORYD3vqx9nmSbV36ILB7eBsaltXkhXJXajnQrjTtNvRShzGHt2XBY3jZDT
	 ZibYXVatUkP5RkS5teBXhsLHVxXWZPYvWyQagaBPUoMpWxT6qYKDO9dK7WBxKo3PmxdxK
	 gU5NbYudIjT4Mchp5tRp5UGGbJWDEMTnJGe6NmMrDZrJOxF77oVN3ZEJify48McsqU+vf
	 NPfnKH8ajr6n68V3jrbYhauD8HT7b18U9UiyBCz69tXkdsf24o0wepKTaA090ZqnOQtHi
	 99tFZyr/tJTkaoj51pnR0JoMW96NWML5Ms2Z2ccfV3q0sWEefaRSg44mwjgHcF2tJOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oqqm3M+L;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B2606A321
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 16:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42B2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oqqm3M+L
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so77530885e9.0
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 08:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883351; x=1796488151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=Oqqm3M+Llrq3Wc2FcuELBIJBZC5OCHQlv3rcHuD2AJ+b9eTfYrAvklUaFk9zeAuXMq
         IsKimKGfp92qBrkVdDB8OBBs21tTl7i1hDRo1+A5tujmAhGIUSngevZNjGq0gIGWJ4hE
         02A73hBJXYQgZ410aog16SlWlZOW4UmQ+F1DylMBtqMRQ2B0kktHJ2AnFRfM1NKc4gB/
         MKkU8ZoB6TFHFnDkVUaLZFk00HXECVNYBtmxwq6RsqPrhFu4tteiMHNs8y7BU3viDslw
         oLlOyg/sR3zQCB3HQ+XW/zS8gc5VOpx7SMetRhMx4ogK+YdNcFiFlq880QiwWr0JARtH
         QBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883351; x=1796488151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=d9SUsoJp87F0FLRIvl971/4veLAjbGxFM3a0Me5arOvUVhnSdYWQcskEFkMPd8aRHE
         DZH2kE6QfVPxWUQUI1QL5rVfoNryz6roUj26iscI68EmIGx6rQFw119QnKYdqyLV8BLK
         vq6DUB7i2ubgBzZ+b8n5ZKWDSiU+HP/eMnMNeys05fbN8lqYnkYtNoODvSPAJ6nsWTDh
         WMksX4efPOUftjK7UJbfLNa08K0G0+nZCAkDqFww4/+PUnf4EHRLmEXLyHtbnC3NfLxT
         2y5c2WpVhKT8DGkZB+cleLPcmRgoWrFLNaMcW92NvERj8Kx+HoPp+8VTW9vIsjV8WEyg
         1WBQ==
X-Forwarded-Encrypted: i=1; AL+hErHZilBTqW2zW/qt1EwSiQ7BUaYV8TMCqEjnOfYJk5gt8LhUkTj343o5i5AjIAzOkLiPu51+h9VLj6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8TzJW/LO+bMvdlAYf2amYPhYbo25FJW//rvvmauU+EkCDw7TL
	zgXtTH8n+/XPew/nKUsm4+rQfsxD8YEJWh4TBymf1pjlKdKEV0Vlcj5k
X-Gm-Gg: AZFdTZdhrdgoXePc/syOf31IiRO+hKMi65cI99vFjRGsHkU00hKSFdGsc2fPJZzIJJZ
	MQb9BxNgK9I4SaiznN8bM1VJkUUR461bAZtbwCxmBbWiOlkqidx/7majVTfo5uivh1RVGNLl/mv
	y5FHi4zdwtX4bCl8/gqk17/NiP6HJfJspek2egggHZ1YdOX+U/fIxujbFzSTwqpphhBr6iWdBDI
	7Qt7eTdi2N7LGn2zSJYZszTD4jK0hrQ56Z/4ORxZNcxATBhghyKJ98ZfnoxSHGNnHjYHn3OYpL+
	jvCd2lhyEYTqeM41PdbJitM6n7yjSAeA8ElrX1a4K5aPwnt9qo5NqZBpTwNAlASMoAvE81nxHo0
	8uOGkPFLW7TjqjE7Fd1YJ/87TlAAmol6in8vtD6UXZjh3ex/VGxpQF8nPR9esLZNea3Vco+V9zC
	78wnc4p55oZEKzApfKKPk99FF5lIjBHRV0iKRBKU5PKmfOU1jPVPjCYENHD4vF71JG8hLTxpmaW
	IACfmjrsk4hhxkb+87ihm5/bW+1cHRQHiEMMQjwcrDIZgkdCpRTgd9XEEU9U19TgZazbdA6st0v
	w4Og2Zblt5DN2AqkpOnryebGBq8BbwkXFi7dz9O3rBsLgOCTGKauuLaCQq4U7I0HI6PwoBnD56T
	3AEr+/dwafhHilH/WFdtAxPea6vmk6qrDL/CQnDYw4JZsww==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr541316905e9.12.1795883351147;
        Sat, 28 Nov 2026 08:29:11 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm748927465e9.6.2026.11.28.08.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:10 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 0/4] iio: adc: Add the Miyoo A30 and PocketGo S30 analog stick MCUs
Date: Sat, 28 Nov 2026 17:29:09 +0100
Message-ID: <20261128162909.2534617-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128021144.67d1672f@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <awluLgvMt9BN1Aj8@ashevche-desk.local> <20261128021144.67d1672f@jic23-hlaptop>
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

Hi Andy, Jonathan,

On Sat, 28 Nov 2026, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026, Andy Shevchenko wrote:
> > Why a brand new driver for each of the cases?
>
> I'd also ask whether we expect to ever see these as useful other than
> for the joystick function.  If not maybe going directly to input makes
> more sense than using the adc joystick bridge?

Two drivers because the two MCUs have nothing in common but the job:
the A30 one is on a UART and pushes framed samples at 9600 baud on its
own, the S30 one is an I2C slave that only answers a 4-byte read
(value, complement, value, complement). Different bus, framing and
flow (push vs poll); the shared part would be the two channel
definitions.

And no, neither MCU does anything but the stick: no other inputs, no
commands. I went through IIO + adc-joystick to follow what the other
Linux handhelds do (Anbernic RGxx3: SARADC + adc-joystick), and to keep
the axis ranges and inversion in the board DT. But since the readings
are only ever a joystick, I'm fine with plain input drivers in
drivers/input/joystick/, as qwiic-joystick and adafruit-seesaw do for
their I2C sticks.

So unless you see a reason to keep IIO, v2 will be two input drivers
(bindings under input/, Cc Dmitry), with your and Sashiko's comments
on the shared parts folded in.

Thanks,
Romain
