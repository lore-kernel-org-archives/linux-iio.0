Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141003;
	b=qnAVyMn6Jc0uu1652f/2CWRhCW5JcJ0rweudnVzTF0ztVIv447LlAiTSikl9h5MTBBPM
	 A66rEBW9aTSxHn63uc/XpPwN3RnBKxvblUxQGHX20XNAg6lQaPHarpJnRiFTZh7trh4zn
	 Z6qqu/qqIbL9tToUa+dEq2+aXydZd7utNHTnebfCyn2XExfVbYl34q/lfBwD6/x4fcOdG
	 PoP4x+p1k81hH7B6GBmdh0B6PDCrQ8H6+Ci8TIJACrA0mxCa8Q9CvYYCTABO6W6PsfHcx
	 T06Z+iqBEzgfah8sLul7+pQg2jfb3nMBn64hhOQybd2WMXuGki1DKp6glwe+ZD0K2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
	b=03g9mXEQTFdzL0G5xxFLQxSBmRjXnplgpnxL1FGjLMxDASVAI7c/Mefj+J7lSvnxiLcf
	 5UYu68H8in69VMV+ewGwLMTfniJO2kC6Bw1P/d2DJNUDUU6n1EBemdJWq4XkIZ0S8Lt46
	 zxSCksJ6HfKeiQYxRObNmnoKsftMH9Qw6pMLZpiDpZucr38aQl14+fOsF6yPN12+kdz+m
	 dAJozY6l5QFrEwiv0DKIyuDQAw4DYV6RfweA5IR0s628ydcccvM5TsapqGNnCQ8jN/O5o
	 Xphbl/X9U4YfYFO4MHnE1hjoxMDtyYz/q/6AFpF7Ooa/HqUdVQc8XzuEGQ3ArW+G7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiTLe8aC;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B023B606A325
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B023B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiTLe8aC
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso4807511a12.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141002; x=1796745802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
        b=eiTLe8aCcH4/Vqi/dA5FuW3NEap6afMirSAw9vrsVOmNhUm/Ll2ZwS00Yyi+1fP8W/
         BdPmIPxSGil68idycrRHxh3FB76rfq86TPGtmf3ikznKTkJhQYNbD1nNGAwnUfwFDIoJ
         tyy8GzAY91ojVw1Yiis+4F/wTL0EExec3yeW3J6dmRu82SjdQ15hjg/K6VWRB3AdaC0t
         dykWthKNG6cm7Tonhe0cZEBVjzlPgbjMG0v8nk/ZQghD0qLVN6meFUFQnZIJyW2bw+ed
         +PQpXvg+aklDdLl5on+F4TYymAuwe+ta3w2t5BvkKEKl11XNYruLPH40SU08+6sXpIIo
         q4Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141002; x=1796745802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
        b=Mk4f77CpB7SgwOUC82Xf5qDXSkmIkjejpKWzJMfYO/X8j8+T8c1wW7rcTCpkEusYW4
         9NmP3FXp6PVEo0BKrZMVgiQ4fLKaLFzeJnjwEec83Lk8ClAtbdUl7ZNchSZTUczKy5Nq
         9GkAb8NqugcNw+wG2SayfdtCATB1BehmIokNTCbIb7VhNO0EX2KSQnmegOa+vLKVms5H
         FWZCCFPUA74xJuL9OvFp01V5HA8gtRxygDpUzNCmDFSt0aSmmsW+w2i+A0fzl/KYXTSE
         FiXCHlnnulXtlcekuXtX295JcbFloEwR5yWR+FJkpwakUsrWUWbTT1/Qw9OvDC2zwDKz
         RJ+A==
X-Forwarded-Encrypted: i=1; AL+hErHfviC4BQFwKHoSrGOQA7KM7l0v0aBUx5ocy7F3GDtKdSeSV5UxNa6jgFuhUjda5lZ9zONVyuXKv5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yai9KOoV7pBQQSYQbKCms3ori8Dgjs9iHgoJ4AjmkVgZMxYU5
	o10xkRdLOL5/LXhNdg+zYiwZyCiczJypiZse6XkILDaoEbLjoe1x+xo4aZZXxLns
X-Gm-Gg: AZFdTZePVq7drtM5gxD/cb3XnvZU8EhLjP936Ru2GjMi4QIsSdQAgeGKCok923L3U7i
	f5z46+ZdxjBhrfwdayRFtYXbDDmlMYr+sOxJ4bx5ZepFNKWJ4+USd9B5p/TyW1UcYizHDrBAmxC
	ihoe51a4IYYycVaRLCdFE6qlS/jXuHkrBAOuZxpLSxLyKxK5mAXP7fXV+GHkB+USMvl7gj5lXlY
	4+l3TIYR647Wf4Q97RY4is+wWiSrLnwgE42BOYJFZ8lu+cbAJLJ+PeWqLooWw9XJrDTYpbzEwjm
	BWqpXrpv8IOpz0CtXYp237YdYcheyQ7FTgDlKPGweX27xIh+qBGXT+kYmXFCTlI9Lb6/HkU8kLv
	VebT6iClpM2TkzLdljntt4EDVQydBkT+tYt3A+LK4KKc6PD/L8NrrZvvQX70bw8m2BasfqE4Z15
	2h5KRf6WpGZevairefw803pxWF9zj4m3MtfXQEiFvnTVdQeJZuSp9XUqaYZRUr/7i1IkygeEG8+
	PnoLSl+NWPAplHDabTShDuVsRELA2xIwfUIeMgGXjlrkq7dzXnNZN3q85Xp8fOFlwXFZTK6r2VT
	6Ae299RTka2zyvH9pXeHbXY4eAD+LT+89aVJzJVazA8d3NZaqkxi1cDgxxMVZoGWKCU=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr37100836a91.2.1796141001676;
        Tue, 01 Dec 2026 08:03:21 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:7b6e:99:978:d068:edcb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm28549929a91.3.2026.12.01.08.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:21 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com
Subject: Re: [PATCH 3/4] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Tue,  1 Dec 2026 21:32:47 +0530
Message-ID: <20261201160247.193713-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <awmhXCDdp73f3Szt@ashevche-desk.local>
References: <awmhXCDdp73f3Szt@ashevche-desk.local>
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

On Fri, Nov 27, 2026 at 05:27:24PM +0200, Andy Shevchenko wrote:

> Are 511 and 1022 mentioned in datasheet explicitly in plain numbers?

511 yes, 1022 no. Page 25 of Rev. F says "The maximum number of output
cycles that can be programmed is 511 x 4 = 2044 cycles". 1022 is just
511 * 2, the max you get with the x2 multiplier.

> This is a mess with shift by 9 bits and plain numbers like 512 (511)
> and 1024 (1022). I'm wondering what datasheet says about all this.

It's Table 13, "Number of Settling Times Cycles Register":

  D15 to D11: don't care
  D10 to D9:  2-bit decode
              00 default
              01 no. of cycles x 2
              10 reserved
              11 no. of cycles x 4
  D8 to D0:   number of settling time cycles

So the shift by 9 is the D10-D9 field. In v2 I added a patch after the
fixes that gives each field a mask, builds the register with
FIELD_PREP() and takes the limits from FIELD_MAX().

Punnay
