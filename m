Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653041;
	b=N7aOvLqtye01mTngmQ4mWuOj2O7X/CNoEgNStstqsfONWWScFSP3z85De/OO3kWoaFYB
	 /4Mqqb1noRiUR2CV+TLzwjxRuVnDy3s0gYj9Jgc9Ia6KRAB0wRUHVA+hq9Pg1rfSMhxvg
	 Se9ihHeOoyGXo8m80BV2Ga2siL0Uw+4J0NPQJAMfwwv05B+6qC4Av2WHxZTVwdHJptu2G
	 9sC6FWN14doGt9a0cyY+ocD+beHPnz6rlgIofgX3FeweOZPZB3Z2BqPjYjQyc1f3oL4mh
	 y0CldZkFfPxG2JcVGGkRsaMSv7rfbarpSguiDgyhrfidB8n/CfcuTmiOAgtZFgG0eHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653041;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A8qm98RIZtxUFW77gXRdX/LCzOIscOgnTDhuoeHTu/Q=;
	b=OxBgDVaZehig3EjESBUtq+ohylSP0Rd/Lw6/4sBECG676NLBi4oMYEvmuDUvVUzInXQg
	 yrfd7O2i14c5pLIqDbWl6I4e/v0cr7ST7wU85mIyNabovrPfQVYyW8wGYcWj9ov21OOUz
	 f14QI0RLH7xc+uZ2UbafDzj0VDhu2q9eVUI1lOugVsTwiaJ3+rAjZxuRNxuIeWX0cWnYH
	 zERHBg+1V80JyUOglB8Ybrl1Y4GkSufZioG+VAWVUbL0G0c9S+huH9LaunbnapuA8hABN
	 tXzpPz+UsWPPZ77r1+3WQIYQqYU0d35PuvtTaNAGlewlen2GtGfNpbYJIQtlZkF0dSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljOIt2GC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1170F606A33E;
	Mon,  7 Dec 2026 14:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljOIt2GC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653040;
	b=0JYIyt/xN82NJMEG/Gg00+Yz9280Tye87v50b7SSUeNLJe8h4ro/mQoF5OATCKUHFHpa
	 9bvrGmGKa+9QZIktN9owqA5lUe8FDjHAbqyDP+gSQV4+I9q9IFRG5wUEPDpRAv7gbUmdX
	 9xCPUuARIbySwgkI1OZaP8Y2HTsFVwKfS96yGy275axwnTp8LSQKKLSPOqmWRIFvV15vN
	 DylmE3DNz2FdMm+rgvb9FjNcfW6RekhVclmm3O02C1HuHyQC+tHs3WoyIovcQ96HbJE7v
	 wjbX8AF3pkEJAI8cNnD6IKfAryhI5kGe4nuHngb6tL7utTKoG2DIQezhbJoBiE7YUDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653040;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A8qm98RIZtxUFW77gXRdX/LCzOIscOgnTDhuoeHTu/Q=;
	b=2b/+lZD3AZCFZtQZ/okOo+YbH2lhNP3IqWbcnga/DZAJHCzX/QvK4t7IbfTAm7yVx1o3
	 4jMCFuVY2Cop/diJZOG4zmgi/sWsKvanQd0r6SWewrSKLr5iyKgxBirSMmOGENzWghWAg
	 k4mJfHnH8EY3VlXYMdNx/6KMOxBYqsGSGP2oILailw/UtRBy6ECNMuGySKiTs11p9e15F
	 uTBiycUPgJAy9oyNWZJNlT3FNGHbO1v9TdSxIepNEDbtXsMicEzH1WRt3F64V3G3RL094
	 f23Tgr/gjKHJQd1a9MOC/mmkSXJGAK2rNUg/EM8hQORgMOVto99X4CMcqbys/vBITKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E1221F00A1A;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653040;
	bh=A8qm98RIZtxUFW77gXRdX/LCzOIscOgnTDhuoeHTu/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ljOIt2GCo5mxKgdMZw6OOhzgsHkJF41kMQ9ezqMvz+CtI9su7a83OtGQQHo+2zbJV
	 +Zxk/SfipKuMZT5YSrqQCIL6i0CBK1wnYlvIWvZfT1Y+SifMjFjqcZCQ+RucHKpKtL
	 e3Tr2z2SgHH5K9J5dUOVkAO1G51aE03UZ46Pq2IbAQ/KsMuVpLhexCDLYgPZddqqCS
	 uiVgF2BMi/rXQrSYGaKChU24eYNUxuJEjwBSbCK9Ih3m+Nv+Uq2rw0DaJ0L7ZtOLpr
	 O8UjRbdAIuGgJZ71jg4sZD+lE7oS35l1VVvI5YwM26bjK86WJe8GPV8DVW/qWtWqJg
	 l4TvdO9opd2Rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A66F50D82;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Date: Mon, 07 Dec 2026 15:17:12 +0100
Subject: [PATCH 4/6] iio: magnetometer: add PM suspend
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
Message-Id: <20261207-iio-mag-ict1531x-v1-4-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=1507;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=bf7SHGp4el71C/xwiNzJJthHh+Mw5NhgZLM7PdCBPuM=;
 b=pLiym3l8SLc6SpyeOxnR1avcaxouZKluaBTydE6qDhyiAAHb06RKlyV8+nbqrlojvUPd1XP5M
 gfDUf7D2p9oB9RImpIKYAbgm1RbI/hPG7nNJ4aqeh9UjEHeqItxhVmx
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com
Content-Transfer-Encoding: 7bit

From: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Add suspend and resume for power management.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
 drivers/iio/magnetometer/ict1531x.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetometer/ict1531x.c
index 82379cd8135c..d51d99f3db6b 100644
--- a/drivers/iio/magnetometer/ict1531x.c
+++ b/drivers/iio/magnetometer/ict1531x.c
@@ -550,6 +550,30 @@ static void ict1531x_remove(struct i2c_client *client)
 		iio_sw_trigger_destroy(st->sw_trig);
 }
 
+static int ict1531x_suspend(struct device *dev)
+{
+	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
+	int ret = 0;
+
+	if (iio_buffer_enabled(indio_dev))
+		ret = ict1531x_disable_buffer(indio_dev);
+
+	return ret;
+}
+
+static int ict1531x_resume(struct device *dev)
+{
+	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
+	int ret = 0;
+
+	if (iio_buffer_enabled(indio_dev))
+		ret = ict1531x_enable_buffer(indio_dev);
+
+	return ret;
+}
+
+DEFINE_SIMPLE_DEV_PM_OPS(ict1531x_pm, ict1531x_suspend, ict1531x_resume);
+
 static const struct i2c_device_id ict1531x_ids[] = {
 	{ "ict15312" },
 	{ "ict15318" },
@@ -568,6 +592,7 @@ static struct i2c_driver ict1531x_driver = {
 	.driver = {
 		.name = "ict1531x",
 		.of_match_table = of_match_ptr(ict1531x_of_matches),
+		.pm = pm_ptr(&ict1531x_pm),
 	},
 	.id_table = ict1531x_ids,
 	.probe = ict1531x_probe,

-- 
2.34.1


