Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997640;
	b=EkagO9XVvxjiMYgYpZ0bhEpXrqEXlrclbwECuGehw/mrrRQMxuynagRyt4BQ3I1yLExd
	 9pBrV65XYAz8vU6zlRa4DgsSjXUFte+jUqxVJMcSgESaSpA8Ru/6WvXc93MGo5HfKN93A
	 kaDznFer+r7radu7td60FIp4jhXhlL18eUrZH+FD0e21Lj4aqBobc5vuCZ56/7rY8bsMu
	 oRA8jv8vvw1AevY3FjWHAmJLnZd/aj9D8psjAAL1OAFo80lX4mLWPWwe8m8Hxetp+lZlk
	 zg9POWLPjvezG5PgdaQygTNs/Y3pwoli2CdS7xvUbVeWhNde4TmgorDpH3KTE6c62Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997640;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SGyrfWTKlV+KypRMXyr+ha4vmqAXGCW227FEzXtAmxM=;
	b=f2tkHASR4nagspGaLxU5MKx7sS5oONWpbPJHYjbzOk0KHs6escdxU1AK7Qrusa6R6buW
	 fdJohloRK0kmCSj9BbCwgYrQJvRRmdBJoWtvJVL3H60rBKm9Epuwi7OTHI8uzgbLUQlmP
	 Wab5e4t4rjhlQPXOe41GZ765xFPx9D4z0/1wC/KKajomH6/XIiB084D475SoJ5CbjBWhQ
	 J2/mcK4qYrYasvsAQF2YhVY4UxW2Sidyxt19CDlKHq0H1etlS7e81F6NKER0CbQPB/nE4
	 ZKk4S4GU4QT+hd+oTwCoyoxUEia9UYxHORW1ijC8OZnLBxAfe1PvRrgUxS6BuKVgfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdUqXudV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9429A606A32C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdUqXudV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CD91F0089F;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997640;
	bh=SGyrfWTKlV+KypRMXyr+ha4vmqAXGCW227FEzXtAmxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cdUqXudV0VBmhSVB68I0IIR6eO+T3xBYMYLp1sSye2dLAos7XyxMByEDEzxcLLao0
	 AMMfdvko16/MPtCkPQd0DiiN6lJ/JyPhjGh6hvJGNQeMi1Ou6qECAo1FklytblFidK
	 Xp5gtbbT7PKaDbgiEecIj+tmipD2MvqMS/Ttz+xDqyHcHV1oztx+K5TDOw4I2jdC2d
	 v6PUGJ/2O+OFIEJ2YdWaBP+YZAyFgB/9I3ehCg/t1CDdku/vJvhNPQ4dcFpNgNCGeV
	 2m3s0+F7WRHwDOqp3ncr4nKTw8zm68QH2oE1nn+WHLXTDS9iVkdmnJ0ZOgzhj1Tt/A
	 3CQdmMHXAP3tg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:33 +0000
Subject: [PATCH 08/15] iio: humidity: hts221: use iio_dev->trig in
 iio_trigger_notify_done()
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
Message-Id: <20261130-messing-immutable3323-v1-8-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1019;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=fWYGWPBJ6+d2iTvSPngKxK+vvyw7YfYAU+oDhctI/4A=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wiB7tBBfoZVn66JBi2n65ypBXfd6b5qYUJ
 VC/jN7u3FGJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNDwD/9Wieu/W0v8s/IY0MEwIpAYUBHV9OMKioQIh61dhziYd4r
 b6It4Re/0LxjCq4KZcBAspIB9GYi1i77EZ2pMjvp6ko70AHzQBzT9EaAFJGBbYuN0c9PoeVjvGu
 GSW4vHNSj1/kHwaTUB0YT+3RB3ZOh0v1b7S663ipsDZ1NZ/zmAuJOwxdyPgAUdddf73ahLY+mb5
 ufOJP3P/SPq5LOrThHyBvAoNhkt5vSI224FLKSc2frTgYQJVGiKQii5T4f6RvXiIoA7I0uP08P2
 txJyABRBHgF18Tv8x4xdSfpSSdtT+BvclyfzqyjyNaZtlMduocsS8svNjMIWG5wFMTzOE0Ej6A6
 aopGFcrYdP9NpTC7qEcaEDiFWf1s8sNkQk42AylwjuSrIB7sw3dyYoX4eVkY9tKLqdZZpDFYltY
 Z431EV/4qA8Eoy25FRFX6UOIWFvpOmEBl/F9Z6dN6hTv0Us8dpKpqfitrO0RUWSty586EAI42ZI
 z8cHeDcuUWghHCKN0BYJCkw/Fz4Z+EmLEx3kQjIEjwcBtQExP1160Y3BbcnN5Fds89WGc7REEhA
 Gdbrcx7tQf0Qp38jhfPk3C1P6CLuDbDIh7W79bZzlsQd/gk7y2s2XbUyOEQ6G1lqd/cwDxbWGO9
 ldNsFvpUvD8QN3FMbNFDGVMhfXaNaopOe2V+Xtw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The trigger handler should notify the trigger that is currently in use
by the device, which is iio_dev->trig. As the driver only accepts its
own trigger, this is always the same as hw->trig, but using
iio_dev->trig is more obviously correct and matches other IIO drivers.
It will also remove one confusing difference in a rework series that
will follow shortly.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/humidity/hts221_buffer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/humidity/hts221_buffer.c b/drivers/iio/humidity/hts221_buffer.c
index 25e7eff0436d..ee81d5e73ab5 100644
--- a/drivers/iio/humidity/hts221_buffer.c
+++ b/drivers/iio/humidity/hts221_buffer.c
@@ -183,7 +183,7 @@ static irqreturn_t hts221_buffer_handler_thread(int irq, void *p)
 				    iio_get_time_ns(iio_dev));
 
 out:
-	iio_trigger_notify_done(hw->trig);
+	iio_trigger_notify_done(iio_dev->trig);
 
 	return IRQ_HANDLED;
 }

-- 
2.56.1

