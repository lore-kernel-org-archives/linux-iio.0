Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085281;
	b=uIPYESVN2u+Uh/Jj5vnBb6+0rhZIinV8PubP9oIN6Pb7epmhILOktHph1QHmv1ArgNWW
	 +/On/7jOOjoYvCZKJsXiq8vpjSyhCDyUf8I7IltpxsCJKShHgiQ88KUd5VUrdzve3jwzU
	 GYITgPewcFEijxB9wStBozmTdvRNd5glkhXuwjxhRKczUmgoTLRMoXnILW2+tfqeQgkBJ
	 7c7e2R36mq4tayhwcTjE8iAlLf68N9auWx3peXM6NrLkj8xRcQx3qRPXIoMX568kAIeZN
	 NvTiY6NEXcCeYxovFfRhtP1eR/JOGPrvQ130QsVkzlq7oq0QhWG8asTPZIgVI+CvCtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085281;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kDhsuRDhriBexmnVdJEEUIk4gpkOIuevBT1VkdKPv2g=;
	b=QPZY4Pazs+K9Q8YTgoZ6Cdv18hVQcE07wpMfr0k4L3z6Y7ucVun/36m1irmJYlQLjndS
	 jMh68apyNuMbZYj1wrbJrKJwxgnuOWHt9edkI5rngRjlS7Zi9lKZI3FU7L0RYanFTf2Jc
	 aZOCoG0lWmk2287QW8ryq+4e/ZWvrbBxgwQujvacHEBoaF1Y1DzjNthrq3G1wjumS6BrL
	 k6aTUjPoj6KGoubPDCDcKpt9Gh6FZ401toMi0Ua4wozfNGYD0jFRVHyg6L33tu4fJMcWN
	 UtEkgnCFO4+7goiO9JuvkEqkxA+ixLivotokSK3c2YVVFXHdRBU7Cdk9gHZK4HfReRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTy66h79;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D238606A339;
	Thu, 24 Dec 2026 04:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTy66h79
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798085280;
	b=GwDdiBpgXjnEkH/MdR30tjbC0nkIiU1Z6DvGh5HFm3yKs7lLN5zrqI3siuI6YHD+zBqW
	 Qh1DnFHhEcK9GxB22JdhW2gI/HprrAGnZpmRVQATxsOfw2/D/KlROc1i9HbYtYfiTGhRZ
	 tO54RG7H7LNrEkTThaQms3QGWzx084PdR+hYo0dfDVZQ4JfYv4yl13fioCROiV3THUeqR
	 RL0ZVJ8ZHtsHbTWFR+1G0bdJ8V9ec6PWLL1gCDEm2YptcsG+3yUNoxT3tHIb4DmdjYbrg
	 TsYWc4eJdseyYoDZM8z7WtsW+GDnTFkxmi5YbXVJHzZStCOZW1SN3aNiB4LakN6vOig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798085280;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kDhsuRDhriBexmnVdJEEUIk4gpkOIuevBT1VkdKPv2g=;
	b=HqhRMZdKcmUx0b/sxeHpCktz2drHLuEK8bQRuuYVxMIW8lmKnmnnpbKsrpkTeW/s2aT+
	 HLxqkIxrlLzDBwm+dh2UA/BruDjh9NGndfdbAtvJX2VAGVY2yJY49mp+i/P6JubrpUvsv
	 ceoLY8/zcfz6K8rvznQIoqpMxrSMRrNWJEGoCPMcYfejG0r8iTT8rvVjkz6H0T6uJ2rW7
	 3MfTCa2rQ8kCZW+7x6KOKCgPH1ebI4rOY1YrukCfgpxxF7oxQ7977xD6yaQ9q3FfR/WrA
	 9JZlCxUUnB6ud84w8CcIjdRE0o4q4Tn+Sl7Vh+rsr/69K4zm8kq9nUTnnNQj+9oi/wA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E4B61F000D9;
	Thu, 24 Dec 2026 04:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085280;
	bh=kDhsuRDhriBexmnVdJEEUIk4gpkOIuevBT1VkdKPv2g=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=hTy66h79JMGnjz5HkepQVDgJoCGnAouVAHslGG0z3CyO+vTrxQmexGnGaJr57xwSi
	 JrB40M01OwLLyIVHVroaAQx+uVm11UmZcdq1CQGMyxYxNvmpJ/wGBHuPEu05yYHTSB
	 zjyXF96Tsewo7E7G0H1tl65WADyouCHc7DndyfgEZzhS72uUUX3Ln/saq9lO2CS+ho
	 pSNeO9sxKjkq23s7X7FNDwSK5YHMTiFMBfwn75wcBnP3KstJhm1wz9DC6RnxtAXwfF
	 xo2b5xP7qgQYaUwOSgsSATnI9nSinl/Zg+n4V+FgLAIIH6EcN4fcHIUy0DhPDdOg8I
	 C+lBCilwly4dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3EDB57337;
	Thu, 24 Dec 2026 04:07:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2] iio: buffer: protect iio_buffer_flush_hwfifo() with
 info_exist_lock
Date: Thu, 24 Dec 2026 12:07:58 +0800
Message-ID: <20261224040758.475-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798085278; l=2180;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=yZheReTk0q+6QE+DOFrWGu2UV1YZzyx3K0K83p0ErGo=;
 b=Mc3HPycdY3tfdUXy6bjZV5hvAUVoEW1JDGMyoJAvrFr0W2wNhf4w1BN1B+EBTVCPh1FRDtMjd
 OXFxYMGNHceAXfA5nCZ1hrNnQBTNjhQJ6hwLaKw1nVEX9WVhsbVdQeG
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

iio_device_unregister() disables buffers and clears indio_dev->info
under info_exist_lock, but iio_buffer_flush_hwfifo() dereferences
indio_dev->info->hwfifo_flush_to_buffer without holding that lock.
A concurrent device removal during iio_buffer_read() can clear
indio_dev->info right before that dereference and cause a NULL pointer
dereference in iio_buffer_ready(), or invoke the flush callback while
teardown is in progress.

Take info_exist_lock in iio_buffer_flush_hwfifo() and check that
indio_dev->info, hwfifo_flush_to_buffer, and iio_buffer_is_active()
are still valid before calling the driver callback.

Fixes: f4f4673b7535 ("iio: add support for hardware fifo")
Fixes: c6f67a1f55a7 ("iio: allow userspace to flush the hwfifo with non-blocking reads")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Rewrite the commit message to be shorter and clearer.
- Summarize the prior mailing-list check below the cut line (Andy).

Prior list check: searched lore.kernel.org/linux-iio for info_exist_lock
fixes; previous patches touched iio_disable_all_buffers() and inkern.c,
and none touched iio_buffer_flush_hwfifo(). Verified the race is still
present on iio/fixes-togreg and iio/testing.

 drivers/iio/industrialio-buffer.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/industrialio-buffer.c b/drivers/iio/industrialio-buffer.c
index 87a16d0..db7cf6a 100644
--- a/drivers/iio/industrialio-buffer.c
+++ b/drivers/iio/industrialio-buffer.c
@@ -82,9 +82,15 @@ static size_t iio_buffer_data_available(struct iio_buffer *buf)
 static int iio_buffer_flush_hwfifo(struct iio_dev *indio_dev,
 				   struct iio_buffer *buf, size_t required)
 {
-	if (!indio_dev->info->hwfifo_flush_to_buffer)
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!indio_dev->info || !indio_dev->info->hwfifo_flush_to_buffer)
 		return -ENODEV;
 
+	if (!iio_buffer_is_active(buf))
+		return 0;
+
 	return indio_dev->info->hwfifo_flush_to_buffer(indio_dev, required);
 }
 
-- 
2.43.0



