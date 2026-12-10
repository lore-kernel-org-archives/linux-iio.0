Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901073;
	b=RTPz0MpwFXoIpEU8fwmpTVYyiknOs7mSIw2qleWyKSqe4QsYdH9RJMJRrlfVlAt695em
	 wfuUHICvjFCR05mRbG5MqaWlKWcJbbsQbojGK1lvB5+Ag4zBGCzxCzLEP/UsQM2p7sQgr
	 8aoNq1018PFO0l1rLpUEpWDue7SAjex1FrzliM+hQmCbLuN1BDj3wju03RTEKsOhbqIxw
	 kbRf7d4CZB11sApJDlw8KsPwD+XQAekWlEhhbYNg36L9QvkasgleqDrmiDGkJ1oDmInGn
	 FoTOe6JZ1a65SWfebluzA48XiYCuJ8X1vIBMEbZ2SPZ3nwaD2KaD6aBEdp7BspvDY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
	b=zHkLC+tendCMcITe4vgCo5/KThLOo2Ss3wWA8U/HpEhmq/AiRt2pmn6FoeAniByMhhYj
	 EQTYWbie0tavqC8wPKngFvxiFhP4PBbDtvMNhTwIaD/Y9hm2byQRrAuagudJ5veObxL3b
	 rgPLHOHkjtiVLBt+zm556UYqT1ZXr3aQ2iywwHXtVUsQ8XwqmJTHQHLsGy/s0k86XPOFK
	 D4GM5fnocMuSW/RgO5DL1oGvIdwknu7CJ7A8Bi6CukXik4qFUCsJ4Ol85qYlPEEHsHZbE
	 Qcumykccr/RuzxeEh+lJSvRZarJw8de/gbDS53nTg53rm/xlKnQ2FIBGBAaRSvxwFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AAgEs097;
	arc=none smtp.remote-ip=209.85.167.70
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com [209.85.167.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF16606A323
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 11:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF16606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AAgEs097
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3512a44d2so893434e87.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 03:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796901071; x=1797505871; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=AAgEs097Sj+S74h6yIBJQ8yH07lRkX7LdsGB9IetxP1NHMsZRudf5geSMV5fTok0SC
         nwns+ohXUDlUvsSGC9pYcr4l63senBsHF/gaa+ha99P41A87o7pueIelsYFaGEPtYqPb
         Lth+EVxcxdTuM7cCgzX8TMQ+1xfbwB2Ug6hgpIvcExGs3Znh8izsvTugmRdSDpIT6nyb
         gYsj1nX3rkXkfJ+TBgEQHvQVp7LmluD2A6QwSyHMrfiuHHK5sDmIOh7jTrQJIK7Efdcy
         6+NyDrLojZhnlTsrsU8YSD0pSEwLDDurhx5KUD+pdSuu7oJEA9zlbWXhxRGT98m60Qfy
         pxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901071; x=1797505871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=k5CICgEuZKIqkuiAp98pSNVJK/wiztaJObLrOtkhApZxQ6GUiYyp/FVjh+Mr3RS4ec
         f0CIqov2eSwDm5nqM7HLoN2PD3mz2WeV9nA596J8+xa7Ctrbf2oTn/9mNcPKHjON3B4t
         Gb0FOVJpEKVqZSD3ZJHb1TvwSbLA9XwdzYa6Y5nDD0Q3/UTHieHu7LSDSljNYIuudY37
         NNdqVLXDXElF52eEMII6xfMx3fg4eISIYyaRc+HDcs3I3stI21X1t9EMCYkfnC03HV5c
         xc/72hL1PQcywDj1fer/QRbG4bn7VZsec6MhPE6OFM0QkG2gOY/IDAanwqouJdL8n8Pw
         +Pmw==
X-Forwarded-Encrypted: i=1; AL+hErHKFGFsa0mkVtW0JyH95mBoF0xlRuD76JQ4e5pixivwedzr7Es21MpK/giTMHRgki1NFgpHyzUuO8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEb45th3FpzRgxvrAOsdGxSsaiz6xDHNDO0evQNbmgFsVfT+h3
	S47J3y8A/LSiAAFCkXF/OrjHsL2xKaTgVWq37zeWQGRuzkqnAlLbgmJl+fYKKO/LgbjSGbLRXBi
	tyoSvVxxVKw==
X-Received: from lfpm11.prod.google.com ([2002:ac2:4acb:0:b0:5c3:1975:229d])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3193:b0:5c3:a59e:5f9c
 with SMTP id 2adb3069b0e04-5c3b4b33d53mr1298826e87.20.1796901070912; Thu, 10
 Dec 2026 03:11:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:11:06 +0000
In-Reply-To: <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com> <20261208115556.3427527-2-dbalint@google.com>
 <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210111106.1332754-1-dbalint@google.com>
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:
> The patch looks good to me, but Sashiko raised [1] a few issues worth
> addressing:
>
> - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
>   latches
>   - I'm not sure there is a good way to prevent delayed MKBP events from
>     corrupting subsequent latches given the current protocol.
>   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
>     to handle the suspend/resume case.
>
> - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
>   wakeups
>   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
>
> - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
>   EC suspend
>   - Stop latching during system suspend.
>
> - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
>   snapshot
>   - Check received < st->num_channels instead of !ret, in case the last
>     event arrives right at the timeout.

Hi Tzung-Bi and Jonathan,

Sashiko findings have some relevance, mostly when it comes to
userspace triggers tied to suspend events, which we don't implement yet,
but plan to. Since for both of you the driver looks good, should I
address these findings in a separate follow-up series and apply v4
as-is, or would you prefer these folded into a v5?

I was planning to send a dedicated suspend/resume-related follow-up at a
later date after the initial driver lands. This would keep the initial
series focused while cleanly covering wakeup filtering,
queued_during_suspend handling, device PM ops separately, and let us
test our userspace pre-suspend latch flow end-to-end.

Thanks,
Daniel
