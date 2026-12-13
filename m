Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159138;
	b=Iuj8F6hfL/vUGDjkCTciwDYgyrYQ5lw0lPWNWRoaQdf9lNWsm7Mb2SKZkNYVe40UeQd5
	 de9TO/4DI9OmgiYKnugFaLiB2v1A7PiLcTFiarrku/yXfpmXgmpTI+cVa6JCmJraYfsfe
	 +zC1NDQiv1oySVKR6NjsAGwCJxrntsCBeCdakNJQakRBufwz3aOh4674jmQXtLwTSCp8m
	 YhRzpNG0VPW9H3Sg8N1xT6A03Q7wYZem0Lgc+6oKqQrXsy9ZjNooyZ4EjikFA9I4ir3Mf
	 EMU7Q7QtGymEGlYtwylhGEHmhNK86G/MIhzEV1xZKHrR9l/0ZpTgdqPYYv10n5t4UaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
	b=D2GWPbe+suiBbtuDXvgonp/tTGmjSC9b+xMQ6sHFRjJaCpp/LxaMBv00Qy5U0ta6fWz6
	 WCYhIeuX95NE7blqeEdHbOsp2Qf1GYMkb8gKUQD7k5OgHzPX/HIijAhGsToj5oKVOZAwR
	 z2eqGOkDxDcUpO3wdCvQXkSbGSvrT0qtoNL29KXPkYX3OxwhWx+ZuosjLWPKiB0KcWXj0
	 VuoFDGLE6nOzi7MIHHt0tuTuEIOTueyyQxYMFaH+FQU2gGrhLEkLnvpks1SetNulVlKw6
	 OUGEEqThxgjipxUbvYo0+wqZg7JCCZRmz4HbjLwm6bJMlL6xK/B0JHH4oPiel6dZ50Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsowCoDj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CF3606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsowCoDj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so3610100eec.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159137; x=1797763937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
        b=bsowCoDjZYmIiQJvQFbvebzeBcuZWHMe3Fo33Z23kGeWz9L3qWrfLHHlmvkj3Z6ADe
         dE1sYMgTDxG9Rliz0ztOLJl+JacwA7KFvLRWpNA0+JvpWfYbW5Pf2d9Jz2r6z4R8Gqm5
         +vHQgGCgLv8rvxzf9S/6w005vpajnKMlQBctCDiZBm+xJTcoHaKJCcCuUT/nvnTnKlQy
         Dw+mtxMTHzh3dBmi5sC4AM01HvMPH+sQ2YInJxy3id5IOqscANocjS88pT+S7rqa48oh
         vRPhXaOr/oofFI+M4vbyEo6BXovfMUGeBMBbot8x6zbCrTK5/2aRE/Q4BaBZbmfEk7qS
         KXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159137; x=1797763937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
        b=n17Tqrgp8jjNyLusw9aKRZ5Nb4b/93pqPMrPCqx5rkMiLRVALyKhkpp0uR6PHrZqYk
         5MG/wAQjVwV60GY7gC4Elv0zCzBBwNWhjui5zKjmq6D1G25jP547XWGNGOdEKcB23uei
         AEtpYnGCO+ZydVEuNPUgIf0+l8Gfq1gh+zmzai5QeywzEObRgLc5dUWv0xwP55mb20iF
         oO1j6wV79lB38IEv9jtzOjBPeUSyvk8jPHpFGnfs//B7j5A9eEKkoHzeyvmnBcADqglK
         mDtCTc8ZtDqeALZ9vZwIoYHE3KraucsUCyVFhpXYtWRwRfvmysWttYUJgRd5QLjCJZix
         qgIA==
X-Forwarded-Encrypted: i=1; AL+hErGrF4JEq75imfW+If+NJZXPlYbIAksl4Ow8BFj39XFvMSn85mTYJ3ivqRaXb4u+11u2cl0uFkKGNG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhSbTbq0m/oQYf3P+CZBsdR/OeBf4up7jXJ5d2CamuwvTiZ9bc
	UlTlVcxZf/iQqXR4vSWD8wtuNrDyMZ7Iq6WeivWbNxpsUvgZ2ihN9Chi
X-Gm-Gg: AZFdTZdBe1+WdlJeadrx31U8ZmUD/tCCTsGqVnExBmEPyLBR63lvjjYV7DB24WUUNsL
	9ZtHiMljwDbm8aM1tMUnVlg8VVaKzl0FPUAIdrv1CgPGrRWEln/s1IPxWlpYuTJCvewyslaNHjT
	sTPZNntkQOKy4lFQ1wmqVl27+962iVEJx8Httq9uHvwxlro+KQi/8GauFhYF9Rj84TpMM/FXef/
	0sAZUoBMvLyPeNUa7MAIHXeHZ4jq1o17WhtlKDmyLogfksU3WwsE/gDh53xYEe/h86Fb3jDCOFU
	NNtnTI9hyFjAlKJX4YWxCMWJKzBleS/cNMvOZHAvfbGDae5e6G9WlbVwxv76o5HY9vIzDHf1Hy2
	P71AdjUK2WmXrIrAT9ElHovikA9KAjThmb3zIQ4M12kWQ8yUcMeMIVC9qdVGLRfuXrGo3552mkR
	eivn/JcgAAMT9o6sQWTDFs2CkED1JYbqedk9v7gdaeZdviIsu51t/ZyBDnFIhKPzfPVA9p/LNcZ
	HFHX0jCTFTw9Uw7kzxeV367BGXOqYlPQXqupLo0eQARx18aN6rOA2HZpn166bfSUAewPjpOjmiS
	awRudzJb1s7uy+7eUMZCtoFgrmGscjeW6aBEg9oN
X-Received: by 2002:a05:7300:8188:b0:389:e4cf:5cf with SMTP id 5a478bee46e88-389f63e89acmr5620962eec.19.1797159137015;
        Sun, 13 Dec 2026 02:52:17 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm16620173eec.20.2026.12.13.02.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
Date: Sun, 13 Dec 2026 10:51:47 +0000
Message-ID: <20261213105148.236017-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105148.236017-1-vineet789thakran@gmail.com>
References: <20261213105148.236017-1-vineet789thakran@gmail.com>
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

The scan buffer used by gp2ap020a00f_trigger_handler() is allocated at
the end of the postenable callback and freed at the end of the
predisable callback. This has three problems:

- predisable returns early if disabling the trigger mode of a channel
  fails, so the buffer is leaked, and the next buffer enable allocates
  a new one.
- predisable runs before the IIO core detaches the poll function, so a
  trigger handler that runs before the detach writes to the freed
  buffer. The driver does not restrict which trigger is used, so with
  an hrtimer trigger, for example, the handler can run at any time
  while the poll function is attached.
- postenable runs after the poll function is attached, so a trigger
  handler that runs before the allocation writes through the pointer
  left over from the previous buffer disable, which was freed.

Allocate the buffer in a preenable callback, which runs before the poll
function is attached, and free it in a postdisable callback, which runs
after it is detached. The IIO core calls postdisable even if predisable
fails, and also if enabling the buffer fails after preenable succeeded,
so clear the pointer after freeing it to avoid a double free.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Fixes: a305b0c9edd2 ("iio: light: gp2ap020a00f: fix iio_triggered_buffer_{predisable,postenable} positions")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.

 drivers/iio/light/gp2ap020a00f.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 773bd751c4fa..5654bfef11c2 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1414,6 +1414,17 @@ static const struct iio_info gp2ap020a00f_info = {
 	.write_event_config = &gp2ap020a00f_write_event_config,
 };
 
+static int gp2ap020a00f_buffer_preenable(struct iio_dev *indio_dev)
+{
+	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
+
+	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
+	if (!data->buffer)
+		return -ENOMEM;
+
+	return 0;
+}
+
 static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 {
 	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
@@ -1451,10 +1462,6 @@ static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
-	if (!data->buffer)
-		return -ENOMEM;
-
 	return 0;
 }
 
@@ -1487,13 +1494,24 @@ static int gp2ap020a00f_buffer_predisable(struct iio_dev *indio_dev)
 			return err;
 	}
 
+	return 0;
+}
+
+static int gp2ap020a00f_buffer_postdisable(struct iio_dev *indio_dev)
+{
+	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
+
 	kfree(data->buffer);
+	data->buffer = NULL;
+
 	return 0;
 }
 
 static const struct iio_buffer_setup_ops gp2ap020a00f_buffer_setup_ops = {
+	.preenable = &gp2ap020a00f_buffer_preenable,
 	.postenable = &gp2ap020a00f_buffer_postenable,
 	.predisable = &gp2ap020a00f_buffer_predisable,
+	.postdisable = &gp2ap020a00f_buffer_postdisable,
 };
 
 static int gp2ap020a00f_probe(struct i2c_client *client)
-- 
2.43.0

