Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592024;
	b=WUqWy+ojZ0Yn3+0b703E6ip8xuFLWeDmFni3jXYBJiXCtHInws7XBtm6fY6whLSz/+br
	 Wccg4W15/XjPEOdsWudHxo3snEuLTCZlzKPo64FZCWsWNClplQERrg7o353Lnc/iN2xtW
	 uofdpxqVNrifQ5kz+oyyC8w4PtSXjDFjpP+uxrkdEmnhKPew+8KfxCXjyvgfA+IwO+/m3
	 k38hrtIGzsdh/yymcElf6x0FDBiNjS8+JN6DHioTN6qNThUEKEmDwf60f498ozamIh/BY
	 F4BYwGLpGHT+26Yy+RBwGhUSJi9LJ6YycRDEssqMy2xriimw3VgQDZdKQFiCB9bX/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592024;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=My+OHFM2KM2J/gLIkI2jqtlP432THmgzkVyC1IpFdEk=;
	b=NksiaJMeG0DVQJXSR3qMB9ORHzBmBPigym9uI8o2zez7dZmNcHUUPQTobQ9W8yKgvIOB
	 kdQwppIfhA9nhZMhpWcwNsmy/085tkAcfpifBgT6rVz1tHWdlObkyLwmFnKHh+iGs1Smp
	 oxr0aBSbOwITIaGC+CrtQeI6QCc57P2cznXNiJaUNORfwI4rftu5Bk2eI2ycVpHVUUolL
	 zB7JlVGvFHiNyPQlC+Hwn7vS0XReywiWHYWTwKp/ZYSuxFtIVju+GlJFsCz8LttQE8xzR
	 c6xyiD68K0iawGtpY4dngLCijP5tfBwzZBH2MI0r2mYXKOFZZ0CW3Nc6EOasxlDxbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KU1eCNf7;
	arc=none smtp.remote-ip=91.218.175.116
Received: from mta0.migadu.com (out-116.mta0.migadu.com [91.218.175.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FBA606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 11:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KU1eCNf7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HOdU6ZeC8YFBLsRkIzLhTg2dN/JRoLjyBhseyrL6jGM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797592021; v=1; x=1798196821;
 b=KU1eCNf7Zl5j1VeT05fafI9qJ9jFr2J5qDqOPBa8BXgIginLVMyzogI9Qg7LoQToX1rf+zV3
 G81OBcqutmG6VEvbvzSOQqxptqLQsFJW9xuLDJ3jaAFFA+58Vzamiy9n7xXR+q5alA9GjfQ5kwp
 7AYzlZ7Q2rXhsoSNQdmkOpiM=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 381956a64d4ce685;
	Fri, 18 Dec 2026 11:07:01 +0000
X-Mizu-Trace-ID: 381956a64d4ce685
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
Subject: Re: [PATCH] iio: adc: twl4030-madc: use
 devm_regulator_get_enable()
From: Siratul Islam <siratul.islam@linux.dev>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
References: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
Date: Fri, 18 Dec 2026 17:06:50 +0600
Message-Id: <179759201082.18241.9148615723385668735.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797592014; l=430;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=HOdU6ZeC8YFBLsRkIzLhTg2dN/JRoLjyBhseyrL6jGM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLe3NoZDYsMGK36L4nEoxKKtBo8ErWkbmh9xaB2AaWrHIe1VZez/i/aPyu09eac6QTXJn3sKSkX
 I1NffPcqCJgs=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The 3v1 bias regulator only needs to stay enabled for the device
> lifetime and its handle is not used after probe. Use
> devm_regulator_get_enable() instead of manually getting, enabling and
> disabling the supply in the probe and remove paths.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
This could have been part of the series you sent converting those other
three drivers.

-- 
Best regards,
Sirat

