Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317020;
	b=ozvBjzuPbr9I8ZAezid+Izq+Yj+jIyGSu+J00uaMoKbJVU9sx9lv8NdynCucf97Swp3k
	 pccYHu1wIu3JNZ1S0weKCWn4GZzsjTWFNINb0e8dnRbHOSA8EnBsVNGIE8x3Nvi21xvbJ
	 tOR3I5jo944phnDU4n8ZcnTUWIEMNxelQNrsMNToGZ4h+1snc4rWaRTihkyUCjfeOVY4Y
	 qUDGP8JgemIfrpWMkRAdgZr8Nr1yYx9awJo4saKEH8GbkEPZEso7WXvqr3WF8XWAOI30K
	 HpkHLtRDVMamqSqvYpqZF8FrmVXVFFHnoIz16WH/O4JZwRCOwFioj7PO/2/0Giq31hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
	b=ocLoTlXZSl0VlHGvkKiEvgZR17wE+p+splQ7D1GmM8n44xvuYsdsLj1hoNikRE+b6SMH
	 65kx8/ECmQv9F6iw1ZaDXrH7H+GmBQfMcEE25PTcIbyThdIdqEvszkLlgmoWlteW3gVvD
	 HltPFsh/lNgF9mQcQEkfL35aq5F5s2y/566P0I8iUKuSjvf3bwcuXUdwvcGvwo7onV++8
	 ifrqCWEiibZDRKjM4v5sAT//YdmLuGFGdstEPeNtq/1SB0myfNLVdlMJD3pwbKA87Gtxo
	 tiW0AR5H/pJnR3z0I1MMjgJ1YwyqPgpu7WRTutzECq06tSkiR1BeVU/XBMHGx7X99Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00AE606A334
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso126332185e9.3
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317018; x=1796921818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=Qbb6246JikI7pDW7ydDu6oFRRk5zBuxeoK0S0xOGyXocjZGprkF1Cv5O3EnZABdnNh
         ZOsHq5E2WBV96PJ1jGPoDo9hZwc0DoSs/pK84GPS/vaTFKtJi0JGT05V10czpherSzYK
         uALrzWSFPRR0GWloe0b3Qexo56s5AWAaIOTO+qepDCo/nvfgpBgWFVIQNedXVuv/zrVo
         7sb50jmH+iQ0ICTIuxOH0vfhbNJ/a9ImhG+wtCu43//kpBCqa2h7wHkI4m+OTgAYvggq
         MpSW04+opd64PueFBbjbUOIyJQoHWCn7j2s5LYf1gsOK/f5sfrIAuNYM6bIrScxOnN2m
         wQlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317018; x=1796921818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=Z/fK81ZeHML1e8q+09QmMJY//++jrftBokw9XJ0kgk2pJKHKbf2waaks+Jum7n0Kog
         BwOMyijTSGnlMUJ2pzgyZmK1n8BYAAHuEJod3Jq5OeW1Wv04bpEz1kTNnhJHZY0B1dbf
         2x2cuIQy/jXjXOF11pa0GF6LMOG5hQXJVtr8cUUfb81Rm90Nk2aDnucb5H6KK53T/evi
         R84+iEjJW1onQDxaSJ+GRxg4IhR42Dwkw//zWKPTco5+1Kn2Zisq+CFuW3V0LYSIVXQd
         yfd5VFCUGy7FHxrmgWPZZtd2fkWIXlhvdQFRbMM6HxWWyVpTLGJIz6Ye8BSOLDsGViW1
         8rDA==
X-Forwarded-Encrypted: i=1; AL+hErGcfgEwT4qNvZCFcz1un6x4v+fd0sqfxgB5H64jO9lwAUMfA39GLgADIw1Rb8vK5f8E9/PKpVEfEmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KER2ovY9cg5t1tjU4xeknug76KAKtRIx59sviAI94K80W0I80
	QPsBw55eDuHFPwywmYLrXni47lw88iY2lkjr/QJV3Xuj/nBQGDuP5GCWS3uh5qfQCwY=
X-Gm-Gg: AZFdTZdbnsnTPCkRbY5jGfZebr5y9H2Q0u7ESLoB4ZfNR2gXEMvJh7yJ3qdGpTMGiNH
	IlsC0O07lWwk3jW3iJ3b1M4FDF0iaevcoqlpCIbqXZg1cPqCUNY+fVA4S9XHjdYvghMASlFwJwP
	IP4V09pt1mGnf7xER4twnM6S+eQGeaKX/sUdLqPIw0n9vszcEq89piV6NsZWdRSZlG1fMvTLSLI
	qxwiMFDvMXV+ZKXWleYSRXaYh/9K+a9Mje8imiNUz6XOrqDJ1NhX1RSSZVbiqM3PFxNzu3cvaTN
	cgabQzB0KY7TyWQFkmTV9SZkEGOngwWfva4gr9fIDUGAJ1J0M3GWvCqh5oruKd1zyEyjA489b03
	EYgjY387P2Jy4BuQhW32O9Iab/2TJQHwix1nEWbMv9FFZn2qSspDrNq8gSjTfUeGi7Xxd5wMsnW
	W82rOBcpxh6/sTIgi9AWL60UFoISIE6hFnV0QqZc9g2hJzPDpFMRk60aR1//lJhPVwdwPmzHbcL
	iYpQpRT+Rs4QgdhvVEGrzBps4Ifbf3a0hUQDK0/7UosZyLdbxPmplk5yQ7kkF+pZg7Ye7giNjK5
	Ls2weaPlduRE2OgUzjj8CsewCGDG22t2V6pG24Ox+uvFbJD6Jh1Vr3vDz2vfTYvvUZucgysjdVn
	p4NsCpvSzhmsSHwN599eaEGuNX22XbRzu
X-Received: by 2002:a05:600c:5306:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bb887c9af4mr801549625e9.4.1796317018597;
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET wait
Date: Thu,  3 Dec 2026 17:56:52 +0100
Message-ID: <20261203165654.54866-3-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

The 1 ms wait after a SET or RESET is tSR in the Operating Timing Diagram
section of both datasheets. Describe it where it is defined, with the
revision and page of each datasheet, in place of the comment at its use
that pointed at the datasheet without either.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index b651f01e1b5d..8142ba741ddc 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -63,6 +63,12 @@
 
 #define MMC5633_CTRL1_BW_MASK		GENMASK(1, 0)
 
+/*
+ * tSR, minimum time between SET or RESET and other operations, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
@@ -144,10 +150,6 @@ static int mmc5633_init(struct mmc5633_data *data)
 	if (ret)
 		return ret;
 
-	/*
-	 * Minimum time interval between SET or RESET to other operations is
-	 * 1ms according to Operating Timing Diagram in datasheet.
-	 */
 	fsleep(MMC5633_WAIT_SET_RESET_US);
 
 	ret = regmap_write(data->regmap, MMC5633_REG_CTRL0, MMC5633_CTRL0_RESET);
-- 
2.45.2

