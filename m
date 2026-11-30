Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069804;
	b=UybZ+Wy3+F27/e46KzjF0jpFzBSzjwmaYYV+qZ5g1GYwfeHySdZJkac5yTkgzQMKbmTI
	 KgZHXpakfZi4qh8We3D3j7uvJtMhOsAkARD2/J52Vte4qKjUtaRaFg+5LE28yDJNe3JaN
	 R+xmPKGILwD6nxHwIezN4KS8zO6IP+UsrEAel8hLG3hgKedwV71UNF+aZ/vdC/yXPwnYS
	 c809ws/CYxArC8ai3ijOC1BtZ+AqKus3QHwqEVpQ9tsADczwkLBZICBcg9cWaxHzWdScb
	 jg/0O8/JeAB0AAgpeM5WleGep9Tdydxz1JAKEtnnQ4cnUwPbEEyB6MIsKXu6B5+GyJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
	b=4tdCmpmmVrlVvadNYSpnwADYcTKDS4k0/S5+jV+pSBGcW96tS2IixFfin/v7jTwfX6cr
	 C4ECXvWEbXuxOjQFoCOg5JDrCNPSRAIbv2Zka2DqtLHOM76nxHhJt/vDwiAw9sdwo6t/I
	 2atf6bNwM5JGFIgUQSNjKiegASyM+U1rQw/ylCoZwReQbtxZ6OFYEIbAo/pgKToyzSS27
	 b6ugDc6qvDA7a+gw6xMY58V5bOss+17lLJ8ink933zHy1z8xZev7x3avQZdALlQjd/FKz
	 WYN5skAO128gBtWoxRrLAXGrtvxliPQ2eSwQrn7KUbBWhSZS9eNzfysErVmt/ovIn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm;
	arc=none smtp.remote-ip=209.85.208.200
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com [209.85.208.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6255B606A33D
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6255B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipAnpyNm
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ad09084d85so39622011fa.3
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796069802; x=1796674602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=ipAnpyNmeLNRNfq8AAE08Kj0YNgxXOJu3laFqAXNcPVEo8FsuCk4vMoPrLH4Tb8YdF
         mO8TXcsxnAMiygAyg8o4OrNpsqcEON8+4Py3tfpUXQctJ64fbrw6gQHsj8U9gO8w5WPq
         8/WQ4ykS3ljgG1vVnXBEQczSNZBnwUd6yJbu+nFXkQeo0UQ4ypqLjH+cF+eC7EY2s1lk
         memhRd8mPTL3wrYEVP0knsoDzSRjfQhhdfjK6ZgdHx2UJAVTeWBJabXydHzzbqHIt72t
         XjjxjYEtz+f/FEPjALy7KqYFvgGLVLLLBmJ4L55SNk9dMAI0O93tAfWiwIJI2rGKDhpH
         h2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069802; x=1796674602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=LL7tLbFTAn0Kf1RA6KEip1jO6hiu8U6xxPBCsgKIQZ0SyBgqxqeNttyYQBvPh5S5bd
         F4AGR3lF9kaFJpQ1e8rgbT8agLHJcvuNZ3cpYTkwX/pGQY8AIXTXLsFCmaMgQm7pVxlZ
         Gvel8dmlZJJRk/RK8scPGfrE5BwvfF1IFTsTefnxarKex9CMpYdxU1XiZNsJculX4wja
         BYLGZ03Fah9PeBxpG8+oXGs2Cti5nTqg4jX7X36MkDkh3pfXkObcH7zUlsAeL+SoStVg
         B7Dp+Sb15IWSQw1eLJnyr20yG/S86eJ1Ip0DBy90Zc1VqlGYKyOKdf/FNB9nda3jMaPr
         suMw==
X-Forwarded-Encrypted: i=1; AL+hErEY/27QM1jwBKiF1fiUyZUIRsJgjBJF9GVyj0TTZXXfxhtefbZ8OiXE+DJAx93ZRyg9W6xvMm9g+tA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m5E23+3KX+bqH52UIOnv6n/6GsoRwujOj0SJlJC3yOPs5bJaM
	bm/9qqRBLoJZJdPXSfK8DAjNL0aMiZg0y1+imZTyCeDlHNBslG9xoogVWIokIUJ46nNWqkNBU1W
	YSUwvHrV9Eg==
X-Received: from ljhz10.prod.google.com ([2002:a2e:964a:0:b0:3ac:e261:f0bb])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9
 with SMTP id 2adb3069b0e04-5c1bc8215b4mr9646287e87.33.1796069802269; Mon, 30
 Nov 2026 12:16:42 -0800 (PST)
Date: Mon, 30 Nov 2026 20:16:35 +0000
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130201635.3600292-3-dbalint@google.com>
Subject: [PATCH v3 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.911.g883d8bcb20-goog

