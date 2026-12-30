Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599008;
	b=V0E8LAg1Kz2l93gtQfUg4lRyiraaTA1zc8W+fixP4MO9n2GA51MVxE2CRnPiJrAG4z3M
	 VGFh62PuCyI1C/lrJFRawvAw6mc525wW3KOJ+OvqC90X27YNZQp8oXuGHoKvUul6eWGEr
	 2Mv71Kz+YhopOyu6Bo7vj99ZHEIkXsXhIrmcuyoDn16yPM1hUNLWQyZJOHSstjNOncsfJ
	 rSRNapN/EaPDa++8yzUlqmDNSVD6eZrhhAEgMyR6rBo0VDE4qHtZalqhss1o7+u+5q2ig
	 boEuxwkkpmWjR9lZWfo7symxbZq4svKgzmXH2qPFmluKvIfLebT6kj1n2DCrqacw9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eyGlXPsYRCEgA02VZF4G4ttyQnBfF9txud/J4REHVoQ=;
	b=oH3o72vQBvLBLwCgnSS0AelIO7Vr6DL+i9TdKe8rX5EjdA7mzyICrYEL7x/ny8TYg14K
	 ao0ONomNJDr+dE5i1VxUkj8Z98H7TcTNtgOF6QihXhFByLOpWBTQ+pMj3Z32Op3eUKwI5
	 DwCIuuHsIV4Bu07KrlGUHPG17AhXqkgY5YuvHwlQUr+gfjB8k0WfrY77GVYmGJ+0AeLQ1
	 IAaLWOeL992FS2sQDe4okrETspS+apy+hQ6n5mpy+NOKnxgWyU3iFTvz2zOqHmibyFu03
	 5uNtVn/o6iN/AaXvpWT2rnMZB3RjUegPxGrvlJMxfwRsgKRsX0O/HpcwGAPZz2YpoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knsLHLEO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E740606A31F;
	Wed, 30 Dec 2026 02:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knsLHLEO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C034C1F000D9;
	Wed, 30 Dec 2026 02:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599007;
	bh=eyGlXPsYRCEgA02VZF4G4ttyQnBfF9txud/J4REHVoQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=knsLHLEOj40gTnSvAFMcGPeKCaioMmtvOrnodmZDO6X6Uo+c3GRn9Awn4cds4mNQg
	 SBNSC4BEi9/H/V60E4IfxKz1REO4HbLN35t1RpqfOkb2UG1h/R1wD+cYKfnyoqLAXo
	 FqM226eQw3FKSjyYYqCIlhX0dUU+qugRfWX2Dig5dIUHZQh19PawBin+lpd4sZBrk/
	 fdaWsVlUEDqJmDOv52UWy1dd2qIJlIP4kWV8HokyLHukJ+si8xylGW8MGX8sq91XP3
	 7OToeb2ORe8jP8sXZWPVZcUQbZhg7pqBns85qACB7cC6sTwC+qzIppZoHdNxfurHV2
	 eR51mYzAkF86Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CE9380820F;
	Wed, 30 Dec 2026 02:50:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v4] net: atlantic: drop redundant PCI state restore in
 atl_resume_common
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859900629.3245766.17542216775605924893.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:50:06 +0000
References: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
In-Reply-To: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
To: Joshua Warren <joshua.s.warren@gmail.com>
Cc: sukhdeeps@marvell.com, irusskikh@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, lukas@wunner.de, bhelgaas@google.com,
 rafael@kernel.org, linux-pci@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 11:59:19 -0600 you wrote:
> From: Joshua Warren <joshua.s.warren@gmail.com>
> 
> aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
> to save and restore PCI configuration space and power state across sleep.
> aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
> unconditionally calls pci_set_power_state(pdev, PCI_D0) and
> pci_restore_state(pdev), originally added by commit 8aaa112a57c1 ("net:
> atlantic: refactoring pm logic").
> 
> [...]

Here is the summary with links:
  - [net,v4] net: atlantic: drop redundant PCI state restore in atl_resume_common
    https://git.kernel.org/netdev/net/c/fc023621abd9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


