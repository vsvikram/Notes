# LOS Demo - Quick Start Guide

## Get Your Demo Up and Running in 15 Minutes

### Prerequisites Check
- [ ] Salesforce CLI installed (`sf --version`)
- [ ] Salesforce org available (Developer Edition, Sandbox, or Scratch Org)
- [ ] Git installed
- [ ] 15 minutes of your time

---

## 5-Step Quick Setup

### Step 1: Authenticate (2 minutes)
```bash
# Login to your Salesforce org
sf org login web --alias LOS-Demo

# Verify login
sf org display --target-org LOS-Demo
```

### Step 2: Deploy Metadata (5 minutes)
```bash
# Navigate to project directory
cd /workspace/salesforce-los-demo/LOS-Demo

# Deploy all metadata
sf project deploy start --target-org LOS-Demo
```
☕ Grab a coffee while deployment runs...

### Step 3: Verify Deployment (2 minutes)
```bash
# Open your org
sf org open --target-org LOS-Demo
```

In Salesforce:
1. Click App Launcher (9 dots icon)
2. Search for "Loan Applications"
3. You should see the Loan Applications tab

### Step 4: Create Test Data (3 minutes)

Option A - Manual (Recommended for first time):
1. Click "New" on Loan Applications tab
2. Fill in:
   - Loan Amount: 250000
   - Loan Type: Home Loan
   - Loan Term: 360
   - Interest Rate: 6.5
   - Status: New
3. Click Save
4. Add an Applicant from Related tab

Option B - Import CSV:
```bash
# Coming soon - automated data import
```

### Step 5: Run Your First Demo (3 minutes)
1. Navigate to Loan Applications
2. Open the record you created
3. Click Edit → Change Status to "Approved"
4. Enter Approval Date
5. Save

🎉 **Congratulations!** Your demo org is ready!

---

## Next Steps

### Explore the Demo
- [ ] Read DEMO_SCRIPT.md for detailed presentation flow
- [ ] Review SAMPLE_DATA_GUIDE.md for demo scenarios
- [ ] Check out validation rules (try to break them!)
- [ ] Test mobile access via Salesforce Mobile App

### Prepare for Your Demo
- [ ] Customize demo data with relevant names/amounts
- [ ] Practice the demo flow 2-3 times
- [ ] Set up dashboards (optional)
- [ ] Create additional scenarios based on your audience

### Advanced Features (Optional)
- [ ] Configure email templates
- [ ] Activate automation flows
- [ ] Set up permission sets
- [ ] Create custom list views

---

## Quick Commands Reference

```bash
# Open Salesforce org
sf org open --target-org LOS-Demo

# Check deployment status
sf project deploy report

# View org limits
sf org display limits --target-org LOS-Demo

# Export data
sf data export tree --query "SELECT Id, Name FROM Loan_Application__c" --output-dir ./data

# Get help
sf --help
```

---

## Troubleshooting

### "Command not found: sf"
**Solution:** Install Salesforce CLI
```bash
npm install --global @salesforce/cli
```

### "Deployment failed"
**Solution:** Check error details
```bash
sf project deploy report --target-org LOS-Demo
```
Common fixes:
- Ensure parent objects deploy before children
- Verify org has sufficient storage
- Check API access is enabled

### "Cannot see Loan Applications tab"
**Solution:** 
1. Click App Launcher
2. Search for "Loan Applications"
3. If not found, go to Setup → Object Manager → Loan Application → Check deployment

### "Validation rule error when saving"
**Solution:** This is expected! Validation rules ensure data quality.
- Check error message for specific requirement
- Example: "Approval date required" when status is Approved

---

## Demo Resources

### Essential Reading (20 minutes)
1. **DEMO_SCRIPT.md** - Complete presentation guide
2. **SAMPLE_DATA_GUIDE.md** - Understanding demo scenarios
3. **DEPLOYMENT_GUIDE.md** - Detailed technical setup

### Video Tutorials (Coming Soon)
- Quick Setup Walkthrough
- Demo Best Practices
- Handling Q&A

### Support
- Issues? Check DEPLOYMENT_GUIDE.md troubleshooting section
- Questions? Contact the demo team
- Feature requests? Open a GitHub issue

---

## Quick Demo Checklist

### Before Every Demo
- [ ] Login 5 minutes early
- [ ] Verify demo data is present
- [ ] Have backup login credentials
- [ ] Close unnecessary browser tabs
- [ ] Test screen sharing
- [ ] Silence notifications

### During Demo
- [ ] Start with business context, not features
- [ ] Let attendees drive some clicks
- [ ] Acknowledge questions but stay on track
- [ ] Show don't tell (avoid reading slides)
- [ ] Have fun!

### After Demo
- [ ] Send follow-up email with recording
- [ ] Provide demo org access (optional)
- [ ] Schedule discovery call
- [ ] Document feedback

---

## Success Metrics

Track these after your demos:
- Demo-to-discovery conversion rate
- Average demo duration
- Most asked questions
- Features that resonate most
- Technical issues encountered

---

## What's Next?

### Week 1
- Run 3-5 practice demos
- Get feedback from colleagues
- Refine your talking points

### Week 2
- Deliver first client demo
- Document lessons learned
- Enhance based on feedback

### Ongoing
- Keep demo data fresh (monthly)
- Update to latest Salesforce release
- Add new scenarios as needed
- Share successes with team

---

## Pro Tips

💡 **Start Strong:** First 2 minutes set the tone. Lead with business value.

💡 **Interactive:** Let prospects click around. Engagement = interest.

💡 **Tell Stories:** Use persona-based narratives. "Sarah Johnson applied for..."

💡 **Know Your Audience:** Exec demo ≠ Technical demo. Adjust accordingly.

💡 **Handle Objections:** "Can it do X?" → "Great question, let me show you..."

💡 **Close with Action:** Always end with clear next steps.

---

## Keyboard Shortcuts

Useful during demos:
- `Ctrl + E` (Win) / `Cmd + E` (Mac): Quick Edit
- `Ctrl + /` / `Cmd + /`: Global Search
- `G then Tab name`: Quick navigate (e.g., "G then Loan")

---

## Emergency Backup Plan

If technology fails:
1. Have screenshots ready
2. Switch to slide deck with recorded demo
3. Share screen from backup device
4. Reschedule if all else fails (better than bad impression)

---

## Feedback Welcome!

This is a living document. Help us improve:
- What worked well in your demos?
- What was confusing?
- What's missing?
- What would you add?

---

**You're Ready! Go crush that demo! 🚀**

---

**Version:** 1.0  
**Last Updated:** October 2025  
**Questions?** Contact the Demo Team
