Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814274;
	b=GfpLeOBe+sUB+Dm9B05sG/50IspRfjd93uXf+GHXWhs9lFi33EcjWMfpOwy3xQDXwo4z
	 QgNsOLb4Yg7Gsd/CDirkYBhZKovDI6RoNOYC67/O4nPoOtiQI6Ogc9jUBkA94nJciXzgg
	 1W2+WeRMHeUR//qF7SV1Bqh6AOju+8/diUtVf+dzVPjbWt6zitLxer9zFL61Vt9WLMtn/
	 9RZSqJlzQS7/7NJF53Dsoud0Prd7QG1RMifpVTacGq5zvGwOXVuRpzMh9HAb1C3zP6vL6
	 4lIx1NpWjfwr1Ar+CG3KGE0/BmgCGrLkqY4OxgM20tk1wvrcYKA64dXPeS+tOvaFtrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814274;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1jnMnPKkYY//V2h4oWpDapL0pcuRkn0bS2pncrsa6H8=;
	b=FEmmKqyKdcrcGmAxaW3MfBYjyMasQ7vwIIWnRIw4rxwij+a8WD/osd/umTGNyjBYeNvf
	 ZvRcVO4YexHO+mPyl2TkyfbuWaHw1mhLyqkk8B9Pr0DATwFlyyXDXsqxTC5SALlEPIYDp
	 9rGxLfda33KolPrCWl6QrBzdYQs9JyviK0BLsAxIr5ZMGiB1bP1i7IFLIPGh5NYLg9HJM
	 noYFzMaTkFBuEo3YLYq9giiANAnDt4YBj4BjvnBWgMQ9BZrP/jOpxh1qtFez7Yt8P6SvE
	 wyMu4oqCLBaoDdT7DaqoBRrAD7D4SRmFG5TYtWkUewIWNkJ3v4gDHpNs4H8HjO3KTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MjlUcMgs;
	arc=none smtp.remote-ip=95.215.58.210
Received: from mta1.migadu.com (out-210.mta1.migadu.com [95.215.58.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A1A606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 11:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A1A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MjlUcMgs
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3bgLzv6BtuNfwJSy1CnlDzCA2w9r8c8XLdLAsO1XKSo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814270; v=1; x=1797419070;
 b=MjlUcMgsvWaYLt7hQS2oN7c6CV13ybVaSs19j2fZTwfa5O0zAt14DAG52nnp0gMpefPG6mRg
 thhJvex08jgLpyaQeh2l54huzq/X3tuydJhG/76KhQ1rzdl8HrVAo5qXsW8ghnfI2RJCclFnvuT
 VyCrrm7IQt7rUih5to1E65iY=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04db196a63389e23;
	Wed, 09 Dec 2026 11:04:30 +0000
X-Mizu-Trace-ID: 04db196a63389e23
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
Subject: Re: [PATCH v2 0/2] iio: accel: stk8ba50: support mount matrix
From: Siratul Islam <siratul.islam@linux.dev>
To: He Xin <hexin@hexin.host>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
In-Reply-To: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
Date: Wed, 09 Dec 2026 17:04:16 +0600
Message-Id: <179681425682.7483.13976965549481513895.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796814268; l=629;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=3bgLzv6BtuNfwJSy1CnlDzCA2w9r8c8XLdLAsO1XKSo=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QA1gxsvYwXxz5tu4YjS3cINeK1tuq0h3VvVb8gBeDLoHDGZykWG+e0/MP+xu7Xv6B0dqTmhT1wL
 qQnacyWlGlAA=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> Split out of the 18-driver series at Jonathan's request, so the platform
> that needs it today is not held up by the generic handling of the mount
> matrix in the IIO core.
> 
> Changes in v2:
>  - shorten the note about the firmware to the brief form Jonathan asked
>    for, and move the remark about the other drivers below the cut
>  - introduce the local device pointer in the first patch, and convert the
>    remaining uses in probe in a second patch
It's usually nice when you have links to previous versions alongside the
changelog. No need to resend for that, just a sidenote.

-- 
Best regards,
Sirat

