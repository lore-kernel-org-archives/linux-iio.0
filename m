Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998345;
	b=qWHoYkKkz0LHJi9b7DvSoZKxvYdAYPLAUKLAaEzjsUViQEqHT1Sj6etOtgGy3piUzlD5
	 Ijn0sBCYgOA+ZCQzmoW7cxuda9C2gRMP9LUMJmFY6Dfm/QS1eKqyqX4HGz3+aBFyy/6PG
	 EDnDLGhFvU/4Lnecvyrf5A/ZR3QcnlLzc6h2rqqi8LZHHxXNVwuofZ0Im74Rmmx3Je047
	 tA9sJjUJly8246Zemuo6rMj9ECLm5uP4/rADj0l1vqmYXgq9BmAol2uwDfZtW8i/9Cj0T
	 Fxt9QmxFz0ZJm8wvMT479zp2Lt96rFDItSXnlxo3wO7jrEsp9iaswT+xNkt8kviH25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998345;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=QDN1ET/up33iXDE/Ouz6yWjaiP6AOJVKv6V1jx9LthI=;
	b=KHVXDa7pRFB8mMGNxFnL7DZkTrwICSH+kCkMVVB7ankKphhe1xR/k67jwh5HUJugGUw6
	 baT6waXn9SHtF9F6PC+PINVulNAIZCOwWsZc8dKJndCp21oLmcOFQdHlHxCK/6BHGLNa4
	 E5yY+NFplV8qRSYCNwvGufIDrazF+ZGbOX+eWBm8/sZOwkqVisyoekkTHBZg+Hy8zkcHP
	 S+cEPk/MIzKNNO2mAFSKda904VykWUSjfIXiEr3AG84rTC7/CEkXstxGsleBq9K+dPBEQ
	 TY8q2pCKHZaR5XQNOT3PWGK7DkoB+bY5BDN1PQTCyL68rcNW2xru3fC67XREAKMCMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=XqzhC54w;
	arc=none smtp.remote-ip=160.236.53.35
Received: from mail-m1602365335.xmail.ntesmail.com (mail-m1602365335.xmail.ntesmail.com [160.236.53.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFB4606A689;
	Wed, 23 Dec 2026 03:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFB4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=XqzhC54w
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ecdf21d;
	Wed, 23 Dec 2026 11:58:45 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>,
	stable@vger.kernel.org
Subject: [PATCH v11 4/6] counter: chrdev: Fix device reference leak in counter_chrdev_release()
Date: Wed, 23 Dec 2026 11:58:30 +0800
Message-Id: <20261223035832.3903082-5-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223035832.3903082-1-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2a10d2e4203a8kunmfc93c332313429
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHk9DVhlOTE5KS0xMHR9MSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=XqzhC54wWD5Z4H42AgumMqZICgpl3XngdI/lWbk4MQJLgWuAZjvbnHjDImBE6+LpMSfYwlPBVxi3+fHZsZpt01zD9v8Fnhl6kuOh53YMUD7UQG1zq0io3vHACbcQL76ur1MgkavGjNDY+uUmyXcWL0SiBiGz49ANsYeJp3TDY0Y=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QDN1ET/up33iXDE/Ouz6yWjaiP6AOJVKv6V1jx9LthI=;
	h=date:mime-version:subject:message-id:from;

counter_chrdev_release() returns early when counter_disable_events()
fails, skipping the put_device() that balances the get_device() taken
in counter_chrdev_open(). VFS ignores the return value of release(),
so the device reference is leaked.

Always drop the device reference, including on the error path.

Fixes: b6c50affda59 ("counter: Add character device interface")
Cc: stable@vger.kernel.org
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v11:
- New patch: Fix the device reference leak in counter_chrdev_release()
  when counter_disable_events() fails.
---
 drivers/counter/counter-chrdev.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/counter/counter-chrdev.c b/drivers/counter/counter-chrdev.c
index 61451ba74ca1..cd1889cba864 100644
--- a/drivers/counter/counter-chrdev.c
+++ b/drivers/counter/counter-chrdev.c
@@ -439,10 +439,6 @@ static int counter_chrdev_release(struct inode *inode, struct file *filp)
 	}
 
 	ret = counter_disable_events(counter);
-	if (ret < 0) {
-		mutex_unlock(&counter->ops_exist_lock);
-		return ret;
-	}
 
 out_unlock:
 	mutex_unlock(&counter->ops_exist_lock);
-- 
2.34.1

