Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015903;
	b=KSKvKOnaAeY8n4TWvjyp2Wo2tuPSEjunR6BVDcsaVaAeo1PbQxVR9OHLvAoZ7TULdApG
	 4tW6t54LUo4i64USPJiuacTiyG/Mr4Z6y57AjFhzLo/EKUHs1D2iT8MI5asq1oJBIkit/
	 KT3Gss2XlTKAWV/AmceVtkkIEtAAW6DMoCc+W5/3TqvgAjiatcg0URazXDE9GYd3ggwHO
	 wgXbTxG7TsCUowV2bLBxX+LWFkjWDAvVPmGUyweK2Ab52keSLO6quG/1PjZ3t4yLt+fho
	 FAm+ntb9tJ9Jf6dfp+x3dmmsBfnYPEcYb3AS65h5gmixMUTafwNjY1yAGzHSAHxx2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
	b=5EuXRa4NUhnYhP676tI7IlFYF8R1L50XgvMFvYTqhat0juanjcAMNROYYOrYCo2xofRR
	 S4KTTSTWqrNx8+ct0T4LIaJWF8miyg19G15RQCy37OvlRCHtdiMWI093H1oiHCJblXQKZ
	 J4bHXPJskK7dbblIqRgxMc5nm+ZN96t/QAXzSXgkguDaCthIkNYpHgalIRSyMmubnn3FW
	 0LBLYzaRkpGCwzp9DYbL5gE+wC+VabkuBdZBYv+WpeEz5fPswCFOl5jjlRjpxwr7dGayT
	 CKFq2EVzjAAOHsyZlpUU2RFN/lhsnYVKUIreGMLLYsmK83rWGRcQFrTtZFsArwgAwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394CB606A334
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 08:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394CB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyIxFwAw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso11633595e9.0
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 00:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015901; x=1798620701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=IyIxFwAwigFjQgsB0HknRuOU89keEA4pTMJbjc+0yvibN58Gf+3LuGsNssdDbk80Gv
         jr/THH5wEYK1HcTj460UEUC3/caIEkcrSdCP6WMN4UDnpXK9JYoAx4D8EfoQF8pCpi6O
         T9Sk5krs5p0o6UArf9l2s78FbJbdUGErjuoVVUP3z2KCCaDl/TrRthS5EOKgWz0JZFc+
         gNMKQCKNZkjaHAqmw0QLB8GmL9ZpWyvMs4ZGiJ2Mc6vgnJNGtb9Yp3tA257ml5xV2Qjo
         hcuncjeNUy2BvzI6XB2NYVyx0G3PxcfHhkshe7r705H84zEfNmjWavA2d3AESbcxhTEN
         7quA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015901; x=1798620701;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WEkW0imDXxUEBCvWFT6gh+I+wETjpXHNJG2V4f8/IbE=;
        b=wbOFikFPa/hvuksAQ+qp8tgC8e6lyy/49r4BBf5e6O3mMV4rvXJlea+zXjJ8miJxkd
         +ThlOr2rb9VeouJpdW90vRKbZQ/YR/P04U3P1MvT7CFCG37SHFnx+EQf0wRS25Snc55p
         2EE/SscwgSa5F6B3GnQc2zcbkWnCYJPx7Jee+/qGnc2TaQuT1uRmCQOwpNgfvMOcMGw+
         A9kvyo24NDTpvZyV1IBJ6PsdGPhHJoNcFDy5tygFcRc523VdIusdZgLInYy7p+gTajeq
         4uzpcIrTKT330UziVUXHNZjsPVl3ZrljayOpAWTGKbJOGcyfENi0DibqteICbz8v17U+
         AumA==
X-Forwarded-Encrypted: i=1; AL+hErE9BIHia9OQAmT4eyi7brYYaoy+ADLv4CW7CFuKiwbD+tlKFvry+E59RLrV3753uFqWyrDZyMZR+vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESG8KBW+Dkh1sH26RAN7WI0wWHMN1mJKEk2netSAsISv3a6bZ+
	2+0aIAM7Y5yfmrD/3g2sjdy7n8ha2hi4xE4JEkN2XNYKchfx/nWnoBM2
X-Gm-Gg: AZFdTZcI8wZ6wmscHjodjGzgvFIp4I+bLB2gEEoC5vs9RsYsQxPEnHD1ZNs+sdIL6jL
	8o+NOe+Tdck90dv3opXdt4ZdnX4ynx7yxky3l/bNu9Pb+n+kIJiQa+X57UYefS3sJrnEuhJNXv6
	uABRWkUSn8OqmFbmFs8XbWCeeRsx9t9mwmSUWN0Dxu0xuk/oHwfCDhMbOQEf3/sVX2omo85ANIZ
	bqlNh65+UPHeggXs6x0DMBnvY5sPmEWnKOw+uQmozxOYZ/S4GXyXNoEZkjuM4CTDH6hhLSVa8Rp
	RXs+htd9f604EBa3DQLWz9EYiFyEaNLeCBX40Bnl6SnJI8gvZaTBv6ht+lpd6EGwCbucPFs8ktV
	DoiwBqEPo2KbZ13vb2jKzLidhNQ4o30tBVhV+vQ8S7PPqkFxMlI2e7i9aHSluXoLmA1SrkGJHUS
	AerGps44oB12+arrNJGq8XkmsrNopjvXewMi6NLlbJWHqMLKGnnDuIoR17q3+IlXXPFW9VjfhON
	1BjxalIaVAFm5I7nJmJP7kt9YrOUS4ydp+NyciF3j+aTDKLk3oUF0S3JBgTEbj1GfrrL1B/zEw3
	+wzCDHdVrqdCtbwKB7PBJ3OvHK5A0z6vBVyNBET7CZE=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr68223405e9.0.1798015901351;
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm353984025e9.12.2026.12.23.00.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:41 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Wed, 23 Dec 2026 09:51:25 +0100
Message-ID: <20261223085125.22580-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173048.5572cd6d@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <20261222173048.5572cd6d@jic23-hlaptop>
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

On Tue, 22 Dec 2026 17:30:48 +0000, Jonathan Cameron wrote:
> Any idea why they are treated differently by hid_set_field()?

My guess is that it's a historical leftover. In 2.5.4 hid_set_field()
also checked the logical range for both signed and unsigned fields.
A larger update of the USB input drivers in 2.5.5 [1] removed that
check without explaining why, leaving only the signed width check.

I put the check in hid-sensor-hub because changing hid_set_field()
could affect other callers. For example, hid-input passes LED values
from userspace unchanged and ignores the return value. If
hid_set_field() rejected a 3 for a one-bit field, the LED would keep
its previous state instead of turning on.

While looking into this I also noticed that sensor_hub_set_feature()
uses cpu_to_le32() on values that hid-core expects in native byte
order. On big-endian systems the new check would therefore validate
a different value from the one passed to hid_set_field(). I'll fix
that in a separate patch ahead of this one in v2.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/commit/?id=d96835d3db3de50bd63fdce9c05beda41eebb9b0

Regards,
Ignacio
