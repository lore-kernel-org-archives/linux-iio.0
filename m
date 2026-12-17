Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515034;
	b=fVD2xqN/8FikHFv/Urie9j0b3rEDuEpZWyW52Ws9RHwwmA4lvPo77VtsEw5L5E66ATCi
	 wSnMgL/WAR/EKIBSfieAYpN/kX4FK2Q/lMoeo/RPzAcfZ3duyNv6ba50Z6xmPOatSekxP
	 gwzCPtumZNarMRhEHpYAYbuoOCVljb+GPeR+iEHUOOKn8Y9PsAPEi9txoBxNT0leIM+Sk
	 XTCig4dH7glURMTc7BJCo9T8CpaS9c88FoKxhhGhQbHNjxBoAFyLIKl5u6y+9Vz671033
	 Tb4HEvmvuyAJOXFMyNFLgxYVDFdtGIWZbYHXEoBdxy7hwtMwRxiD1ZFfYoCSeZ6ecng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
	b=TBzFcK/Su2prQPUFZ1JqaZrh4W+fF27mhG5+LGAmn86O0puSXdSBJcrNieooud8rxTHf
	 Jywx/C1gJS/qY3CNpUJaUuP/rw44lFldcjxAx80L7SgBiT2R8J6sdrWUYpLbtCPscLcet
	 LgaU7UoKgOTITVLsgu767axJiAzay5jxZrMM9AbctnE64aJNBM/ZTu30XyOR08LOEPrXt
	 0Vmd+Y6NJ/Ec8k3JuoUjf9jlv1xla0rZw8bArkjXJKiORqEYluizP7wvrGNlRpV1y5OkH
	 3EQHUrG5JQKXJGah136sySzj832lFuwbclJre1vpnt/qJD15045EHDkmmlER31zox4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDzdx0xI;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3FB606A32F
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 13:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDzdx0xI
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so393390a91.2
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 05:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515033; x=1798119833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
        b=xDzdx0xICeeVqlb7DkMr2qa9CVZsfD2jA8cia9v74B68wyMHPjWM1f1UFDseYns+u9
         8xeejoZS2qa5CErAtWcwPOAynOrQYpMhJmnWMkeM06QuAD4EeTHXpQzzRwc8xxooxzT/
         nq9A8TEzvaC8sive+XE3IEEbwVoeiZoMflOdP6T7Q9mNFPLiR3e5JBBpluJznlR5sUgc
         035LXIyk1MJWfDDIOkPlHOhCu47wB+vbhwk36HhbCt/z84SrRN/s4sXL9Kt2xkJJUf62
         FdovgPDIfWAF2RqEFgxPEFUvOR1McTBlammw9Xi2pQHcn5e8rKFa0W4YWV8L6jN8KAi2
         sIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515033; x=1798119833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
        b=Yf8k5l5jn1EWdGHlY+/mkWR0cZxpcj08kmTTEI6SvNQkJLiIxsN3SlWW4m1Hnc2etg
         YcA0shUpF6hgOVf3lo38U2mchDT1IZu6jTIqGukB7fEoZlbN2FzeMbyH3vW6t+v1QeOG
         zEB/SkM7N8dTao4Rwzm0lHkUf0H4b5eKVpQSAIqmabPbZJpJqxv6yOSCdUbweRoLbgzz
         LKDk6HXMxtjoyHi+HGIvDWPKxdrZ3aD1EptXuaab5gL95II4UfjS+d7t6luq+OARy+3i
         EpKCoqUjT+0P67ghrxKpKoovqGjXD+M+LDrcpRmmiq2qLHRwVwWMEJMuYqW5eUwjcTmD
         6S8Q==
X-Forwarded-Encrypted: i=1; AL+hErGywNyrLuRVLQUcohu8iAZGZrevVswu1UU8mwEulsVCK9W4O8XVd47iJVixsdg28mFe3fFW15Jal7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbtmMKUzAJm/Bw2yV5kGlwR7MuKdnmC/emaxQ3wwR7lvsu8Akc
	pJ5dMLmvLLiAu9HmvWYOpfSbx4Y+CBLepzVkMjzaFQRg7h0jtrKT6rc7
X-Gm-Gg: AZFdTZdUQlb2IDXo0r1jRqzOf7QehPWAUsnnisXbCIIjdl96nduuAudr9AyrJiKyi2j
	PRkGKW6W7d1+qaQcqmH58k5sMHmUPrihJe5nVu3y+7GhEsTISmKxqhdSO4W5HPJpOSRZ1JCfoyy
	YGa5PzAa9E0kpi1yg/SVCMWUHPmUmjTu+WrZ0W0BGJPrF/bC731Q/KeFM945+VTK8JGDYgSEroX
	8RrYFVmU1ZzNyEQbe9hCjGh1GY1OLDyy35xHQ+QXZEgxil5APDPhWIK5rAkEMfCuDJWQ1QlXzj+
	rwGeliii4cnj8m2dqPTzI8u3FOpVwn/UaLGumGnERv+R/Q1mT07Ngonn2LvUjUzTb2ATP8CagcT
	64lNr2TCklrWsBF8J/P+kMZZUv7Zj5OOJ+T6l6kStiaBHlKMP5R68ZuOsmSbwYKH+ob1xNsgSl7
	rclFf70spwxct9Agd+UWCnfxfKikQCociJLAUrFCbAaseOJ01hoNokZOd5bjfzz9L9FV86OINiX
	dLc1uHqpWhuerq3PtL5X2s3matiiu9K3ywal7JjHjNGgSgFzP/q6g3raYeImvGj2aRGDAl26WT+
	agnhPvJ7ihyJSKdi2rJWDRM+KCYJlJEuj6qEKOQkPWrR+TsGbYIwZZal7dYvfCc=
X-Received: by 2002:a17:90b:4b0b:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b96fe34cb4mr1474610a91.12.1797515032870;
        Thu, 17 Dec 2026 05:43:52 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm8659254b3a.21.2026.12.17.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:43:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Thu, 17 Dec 2026 13:43:28 +0000
Message-ID: <20261217134328.119839-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214015234.31a429e0@jic23-hlaptop>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <20261214015234.31a429e0@jic23-hlaptop>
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

On Mon, Dec 14, 2026 at 01:52:34AM +0000, Jonathan Cameron wrote:
> Some recent discussion (look for a thread with Matti and I)
> There are advantages to returning IRQ_NONE.
> We were also discussing more about when iio_trigger_notify_done
> should be called (the case here falls into that discussion).
>
> So I 'almost' agree with your fix, but not completely.

Thanks, I have read the bm1390 thread.

Would it work for you if v2 keeps IRQ_NONE for a failed read and only
adds the missing notify?

	if (ret < 0) {
		iio_trigger_notify_done(indio_dev->trig);
		return IRQ_NONE;
	}

The handler would then run again on the next trigger, so a single bus
error no longer stops the capture. If the reads keep failing, the
spurious interrupt detection gets to see every IRQ_NONE. Today it sees
only the first one, because the handler is not called again after that.

Or would you prefer to leave this driver alone until your rework moves
iio_trigger_notify_done() into the core?

Thanks,
Vineet
