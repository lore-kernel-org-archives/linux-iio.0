Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159856;
	b=aTmDzmTq0Lz1ywqslTsEbRS+gNaSvFGMnpwUiugzv6HW4xeQJ6nCjgk5CNgwQl0K6o0/
	 Tw9KCezsG7KZJ5ur7SN2ci8dKUjNMnOBrgm5XkP8asEWdzLYrE3InN7+UcL21QMSu5QEL
	 WzoX/7pFIJsJ+BYHKtfJ0ggtR5Gjdqo2Q+LSNvaIDjlILS+MCXYKYOAWuXLA62xEATDTu
	 rBXrbC3RI+5Iqrif2eRGIwE8M+UWc3hIXTFzgDhvFjZjsliWSlcFdVruLdSpsq++5R6iX
	 +09qrCSkM+z+RDd9ZeHKxEtfZ/J+ePd26oWz5XTEnqZjRya7nC0NdOJGid9bnhD2hoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159856;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9ESSZv52hjCpca9TIp0T2KicDr7Su5zGW5YNH+NjB2w=;
	b=fweGrGUEarY25tYYQawwUAamme15dw5FEP5EDMJhuCGBzf+qoeDYrH2b92l2paht4yHk
	 x8nj1nZixGgw0fRZMu2yfTOUJdbDIJgB84K4nD8dzL8+zOkEZlGYYC1tXv7s5BZKAhPPE
	 HVD6SjXtcz0MFlMaT4gUkwh2EtP+AzXxxi43V1fjw53K0q5PTgJQBCb8VkAVX7UvUQ3q5
	 GlUlqeNAahzSpfjtHIfVwmU34TVc6u+wjBhMUUTjLcNRZ8z0VLzjeAoSmLu3qETwbgUfV
	 8GHKD4fx71G/HAb46LGlCYQAW8wpHAtE0t40D++vRWBrqP4ycES6md5oPq/NQ+SVt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QVbVGzDe;
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0172A606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 11:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0172A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QVbVGzDe
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GhLGD3k8hrwnQDMLaunMTpFciG6jpCwFdooTIjlH5us=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797159853; v=1; x=1797764653;
 b=QVbVGzDeCVxonrDGXwMm2NuIul8Ri6grd1TBfSnqf0prZK1W8DiXOVJS0632tGcxCGpBZ/R8
 y8KfIzc9x0KO2C5Fj3mNdEzT5/F3lMFkwR67DZZbsACr6X5qirll6W/clVEF52bolhStG5B1nkf
 Q/EV+tEl7QN8Wo4bZdwx9fmo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e417373d59c9a637;
	Sun, 13 Dec 2026 11:04:13 +0000
X-Mizu-Trace-ID: e417373d59c9a637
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
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
From: Siratul Islam <siratul.islam@linux.dev>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
 andy@kernel.org, linux-iio@vger.kernel.org, petre.rodan@subdimension.ro, 
 stable@vger.kernel.org
In-Reply-To: <20261213104937.232440-1-vineet789thakran@gmail.com>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
Date: Sun, 13 Dec 2026 17:04:04 +0600
Message-Id: <179715984458.11373.18274489363318580442.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797159847; l=664;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=GhLGD3k8hrwnQDMLaunMTpFciG6jpCwFdooTIjlH5us=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHem5QOWDaQ/MfPjTFAHk86YLrPeHi15TrCKPhg51txS9joPncAvT4/Gm2zsZav9yBLQHlo8SFJ
 oas2ApoFoBQI=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Sun, 13 Dec 2026 10:49:37 +0000, Vineet Thakran <vineet789thakran@gmail.com> wrote:
> If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
> without calling iio_trigger_notify_done(). The trigger's use_count then
> never drops back to zero, so iio_trigger_poll() and
> iio_trigger_poll_nested() ignore every later trigger event, and buffered
> capture stops after a single failed bus read.
> 
> Skip pushing the sample on error, but still notify the trigger and
> return IRQ_HANDLED, as the handler did before the conversion to regmap.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

