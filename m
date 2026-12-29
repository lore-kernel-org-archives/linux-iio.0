Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576143;
	b=C3iiiiNicU9EfcO4e2Kl4igWRxdxE8kaWNPZR6fhTmyEpXU8XcKMOnH6B7ABF9FaIIXX
	 skDO3vjNAWPHu3HH7678b2z9enXNqXhmxqC83mMq3k4x6jm3VkgJ+bQyAUXtClKucm4I8
	 Bdt5VfMoeyzUlp/v5go2uIqEEcDTPPNoaaXNhTUZPLsAjG/mYGvUNlDTV+GJSXgmMgzXA
	 bvHnrqKosRRWXYP7lK+XWs6qSpYRKApKylpajruxl4dUEUNvmYLlV8zHxAxwdYcyELwIS
	 msJcfuPLXy5TONwvItpUEl7M/2+zRS4UjKmuDCBerdP9X6RP7czMalDtOdNAkd5Jlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576143;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=X2GMQJT44fc11kFzxHkRzHn0BFkqlUUCSB3PsQonEoY=;
	b=QDYsJ3c8yiQ1YW5r4VCp1hhe+1s2cfCfNuNQwT1DYDQYeJLZ366Aqm8Ak0HYWvQdKs9z
	 ugUcWAEMsx4uX+zkluSSNrLO1YMVpFEjEFtf8sC4EGYgbJMq9SU+hNHy/QZsEFMjWVWuD
	 PMlXbKqx3OOcQRhYJXwzqkngf8ecXaay3rtQv9V0rlxHNYiOBq3g7XdE83wqMca7HoPy6
	 k+BRzWPtufBLTdNNDD/Dqbw7I/F/zpriW40Qyv0OjMyHRiNPLH0xTCEGwOuFU86DfJUQm
	 WNMIAoxqCCvxuD98BIgz58reTu+eqdpegYjMa+9o3laCHtlYTWYohqRj30RwrLIn0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fl6S+7l7;
	arc=none smtp.remote-ip=91.218.175.56
Received: from out-56.mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A960B606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A960B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fl6S+7l7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QPt0yuWdQIiXHbhiIKIKxTuJCBqLLnF5yBWCgGOdV/4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798576140; v=1; x=1799180940;
 b=Fl6S+7l76K3HgJYiHXAQnYqbi5RQdezHT958U42j6Bwcha+x39be7asGUJHlp0ho+EZ6cxmS
 9TZqVIfD84A68mqbMVBUu2oDT2FTAYJQUsdRs96P6cRiHqqGUGIclqX+Vib58qMdgk5kRAqTzkZ
 dt6HOQB2fUTG4mRFNOs5V93o=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bcca25a6498e76be;
	Tue, 29 Dec 2026 20:29:00 +0000
X-Mizu-Trace-ID: bcca25a6498e76be
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] iio: accel: adxl345: Set the default inactivity time
 directly
From: Siratul Islam <siratul.islam@linux.dev>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: jic23@kernel.org, nuno.sa@analog.com, Michael.Hennerich@analog.com, 
 linux-iio@vger.kernel.org, linux@analog.com, dlechner@baylibre.com, 
 andy@kernel.org, l.rubusch@gmail.com
In-Reply-To: <20261229153241.25545-1-istiaqmahbub84@gmail.com>
References: <20261229153241.25545-1-istiaqmahbub84@gmail.com>
Date: Wed, 30 Dec 2026 02:28:43 +0600
Message-Id: <179857612380.45033.9010534023243586492.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798576134; l=510;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=QPt0yuWdQIiXHbhiIKIKxTuJCBqLLnF5yBWCgGOdV/4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEohxHRQFDAmiPPyg7m+gFnnxh6yYozgZZYfSqMrr/yb9ARyy6NojZQ6bGaItDoKBsY8tBehrj6
 W+m2zn1paBQw=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> After changing the output data rate, adxl345_set_odr() passes two
> zeroes to adxl345_set_inact_time() to select the default inactivity
> time for the new rate.
> 
> Call adxl345_set_default_time() directly to make that intent explicit
> and avoid relying on the special meaning of a zero period.
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Link: https://lore.kernel.org/linux-iio/azPCJu_f78-SO4wd@ashevche-desk.local/
You can drop the link tag.

-- 
Best regards,
Sirat

